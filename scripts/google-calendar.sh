#!/usr/bin/env bash
# google-calendar.sh — Fetch upcoming calendar events via Google Calendar API
#
# Usage: scripts/google-calendar.sh [days_ahead]
#   days_ahead: number of days to look ahead (default: 2)
#
# Setup:
#   1. Create a Google Cloud project at https://console.cloud.google.com
#   2. Enable the Google Calendar API
#   3. Create OAuth 2.0 credentials (Desktop app type)
#   4. Add http://localhost:3000/callback as an authorized redirect URI
#   5. Create a .env file in this directory with:
#        GOOGLE_CLIENT_ID=your_client_id
#        GOOGLE_CLIENT_SECRET=your_client_secret
#        GOOGLE_REFRESH_TOKEN=your_refresh_token
#   6. To get a refresh token, run: node scripts/google-oauth.js
#      (or use any OAuth2 flow that requests the calendar.readonly scope)
#
# Calendars:
#   Edit the CALENDARS array below with your own email addresses and tags.
#   Format: "email@example.com:TagName"
#
# Requires: curl, jq, python3
# Output: compact text timeline sorted chronologically
# Degrades gracefully if any calendar fails or credentials are missing

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ENV_FILE="${SCRIPT_DIR}/.env"

# ── Configuration ──────────────────────────────────────────────────────────
# Add your calendar IDs and display tags here.
# Format: "calendar_id:Tag"
# Your primary Google account email is always a valid calendar ID.

CALENDARS=(
  "your.email@gmail.com:Personal"
  # "work@company.com:Work"
  # "shared-team-calendar@group.calendar.google.com:Team"
)

TIMEZONE="America/New_York"  # Change to your timezone

# ── Load credentials ───────────────────────────────────────────────────────

if [[ ! -f "${ENV_FILE}" ]]; then
  echo "Calendar data unavailable: .env not found at ${ENV_FILE}"
  echo "See setup instructions in this script header."
  exit 0
fi

source "${ENV_FILE}"

if [[ -z "${GOOGLE_CLIENT_ID:-}" || -z "${GOOGLE_CLIENT_SECRET:-}" || -z "${GOOGLE_REFRESH_TOKEN:-}" ]]; then
  echo "Calendar data unavailable: missing Google OAuth credentials in .env"
  echo "Required: GOOGLE_CLIENT_ID, GOOGLE_CLIENT_SECRET, GOOGLE_REFRESH_TOKEN"
  exit 0
fi

DAYS_AHEAD="${1:-2}"

# ── Get access token from refresh token ────────────────────────────────────

ACCESS_TOKEN=$(curl -s -X POST "https://oauth2.googleapis.com/token" \
  -d "client_id=${GOOGLE_CLIENT_ID}" \
  -d "client_secret=${GOOGLE_CLIENT_SECRET}" \
  -d "refresh_token=${GOOGLE_REFRESH_TOKEN}" \
  -d "grant_type=refresh_token" | jq -r '.access_token')

if [[ -z "${ACCESS_TOKEN}" || "${ACCESS_TOKEN}" == "null" ]]; then
  echo "Calendar data unavailable: could not refresh access token"
  echo "Your refresh token may have expired. Re-run the OAuth flow."
  exit 0
fi

# ── Date math ──────────────────────────────────────────────────────────────

TIME_MIN=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
TIME_MAX=$(date -u -v+"${DAYS_AHEAD}"d +"%Y-%m-%dT%H:%M:%SZ" 2>/dev/null \
  || date -u -d "+${DAYS_AHEAD} days" +"%Y-%m-%dT%H:%M:%SZ")

# ── Calendar query helper ──────────────────────────────────────────────────

fetch_calendar() {
  local calendar_id="$1"
  local tag="$2"
  local encoded_id
  encoded_id=$(python3 -c "import urllib.parse; print(urllib.parse.quote('${calendar_id}'))")

  local response
  response=$(curl -s -H "Authorization: Bearer ${ACCESS_TOKEN}" \
    "https://www.googleapis.com/calendar/v3/calendars/${encoded_id}/events?timeMin=${TIME_MIN}&timeMax=${TIME_MAX}&singleEvents=true&orderBy=startTime&timeZone=${TIMEZONE}" 2>&1)

  local error
  error=$(echo "${response}" | jq -r '.error.message // empty' 2>/dev/null)
  if [[ -n "${error}" ]]; then
    echo "WARNING: ${calendar_id}: ${error}" >&2
    return 1
  fi

  echo "${response}" | jq -r --arg tag "${tag}" '
    .items // [] | map(
      select(.status != "cancelled" and .summary != null and .summary != "") |
      {
        summary: (.summary // "No title"),
        start: (.start.dateTime // .start.date),
        end: (.end.dateTime // .end.date),
        tag: $tag
      }
    ) | .[] | "\(.start)\t\(.end)\t[\(.tag)] \(.summary)"
  ' 2>/dev/null
}

# ── Collect events from all calendars ──────────────────────────────────────

ALL_EVENTS=""
ERRORS=""

for pair in "${CALENDARS[@]}"; do
  cal_id="${pair%%:*}"
  cal_tag="${pair##*:}"
  if events=$(fetch_calendar "${cal_id}" "${cal_tag}" 2>/tmp/gcal-err); then
    if [[ -n "${events}" ]]; then
      ALL_EVENTS="${ALL_EVENTS}${events}"$'\n'
    fi
  else
    err=$(cat /tmp/gcal-err 2>/dev/null)
    ERRORS="${ERRORS}${err}"$'\n'
  fi
done

rm -f /tmp/gcal-err

# ── Format output ──────────────────────────────────────────────────────────

if [[ -z "${ALL_EVENTS}" && -z "${ERRORS}" ]]; then
  echo "No events in the next ${DAYS_AHEAD} day(s)."
  exit 0
fi

if [[ -z "${ALL_EVENTS}" && -n "${ERRORS}" ]]; then
  echo "Calendar data unavailable"
  echo "${ERRORS}"
  exit 0
fi

echo "${ALL_EVENTS}" | sort | awk -F'\t' '
BEGIN { current_date = "" }
{
  start = $1
  end = $2
  title = $3

  split(start, s, "T")
  date = s[1]
  split(s[2], st, "[-+]")
  start_time = substr(st[1], 1, 5)

  split(end, e, "T")
  split(e[2], et, "[-+]")
  end_time = substr(et[1], 1, 5)

  cmd = "date -j -f %Y-%m-%d " date " +%a 2>/dev/null || date -d " date " +%a 2>/dev/null"
  cmd | getline dow
  close(cmd)

  if (date != current_date) {
    if (current_date != "") print ""
    printf "%s (%s):\n", date, dow
    current_date = date
  }

  if (start_time != "" && end_time != "") {
    printf "  %s-%s  %s\n", start_time, end_time, title
  } else {
    printf "  (all day)  %s\n", title
  }
}
'

if [[ -n "${ERRORS}" ]]; then
  echo ""
  echo "Warnings:"
  echo "${ERRORS}"
fi
