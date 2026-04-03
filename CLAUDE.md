# AI Executive Coach

An AI-powered executive coaching system with persistent memory, behavioral pattern tracking, and somatic awareness. Built on five coaching traditions: Mochary Method, Trillion Dollar Coach (Bill Campbell), Marshall Goldsmith, The Coaching Habit, and Radical Self-Inquiry (Jerry Colonna).

## How to Use

**First time:** Start a conversation and ask to set up your coach. The onboarding interview takes 15-20 minutes and builds your profile.

**Every session:** Say "let's do a coaching session" or "coach me." The system reads your memory, checks your data, and runs a structured accountability session.

**Between sessions:** The memory system tracks patterns, commitments, and progress automatically.

## Files

- `SKILL.md` — The main coaching prompt (session structure, pattern recognition, memory integration)
- `onboarding.md` — Setup interview that builds your coaching profile
- `frameworks.md` — Reference card for all 5 coaching frameworks
- `voice.md` — How the coach communicates (direct, specific, earned encouragement)
- `.coach/` — Your coaching memory (profile, patterns, working memory, session archives)

## Key Principles

1. **Memory persists across sessions.** The coach remembers your patterns, commitments, and trajectory.
2. **Patterns are named, tracked, and promoted.** Recurring avoidance doesn't get lost as conversation history fades.
3. **Body signals are first-class data.** Every session starts with a somatic check-in.
4. **Data sources are optional but powerful.** Connect your calendar, task tracker, and goal tracker for richer sessions.
5. **Human-in-the-loop always.** The coach never sends messages, makes decisions, or takes actions on your behalf.

## Connecting Data Sources

The coach works without data sources. It works *better* with them. During onboarding, you can connect:

- **Calendar** (Google Calendar API, Outlook, iCal)
- **Task tracker** (Linear, Jira, Todoist, Notion)
- **Goal tracker** (custom markdown file, spreadsheet, dashboard)
- **Activity feeds** (git log, project boards, publishing schedules)

See the setup sections in `onboarding.md` and `README.md` for connection guides.
