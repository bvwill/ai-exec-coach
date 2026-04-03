# AI Executive Coach

A persistent AI coaching system that remembers your patterns, tracks your commitments, and holds you accountable across sessions. Built on five coaching traditions. No code. No dependencies. Just markdown files that Claude reads and writes.

Works in **Claude Code**, **Claude Desktop (Projects)**, and **Cowork**.

## Quick Start

### Claude Code (CLI or IDE extensions)

```bash
git clone https://github.com/bvwill/ai-exec-coach.git
cd ai-exec-coach
```

Then start Claude Code in that directory. CLAUDE.md loads automatically. Say "set up my coach" to begin onboarding.

### Claude Desktop (Projects)

1. Download this repo (Code → Download ZIP, or clone it)
2. In Claude Desktop, create a new Project
3. Add the folder contents to the project's knowledge
4. Start a conversation: "set up my coach"

### Cowork

1. Download this repo
2. Open Cowork and select the folder as your project
3. CLAUDE.md loads automatically
4. Start: "set up my coach"

### Any Claude Environment

The coach is just markdown files. If your Claude environment can read and write files in a project folder, it works. No MCP servers, no API keys, no runtime.

## What's Inside

```
ai-exec-coach/
├── CLAUDE.md                      # Project instructions (auto-loaded)
├── README.md                      # This file
├── SKILL.md                       # Main coaching session prompt
├── onboarding.md                  # 15-minute setup interview
├── frameworks.md                  # 5 coaching frameworks reference
├── voice.md                       # Coaching communication style
├── scripts/
│   └── google-calendar.sh        # Google Calendar integration (optional)
├── .coach/                        # Your coaching memory (grows over time)
│   ├── profile.md                 # Your identity, goals, data sources
│   ├── patterns.md                # Behavioral patterns observed
│   ├── memory.md                  # Working memory (tiered with decay)
│   ├── synthesize-session.md      # Memory processing prompt
│   └── sessions/                  # Session archives (append-only)
└── examples/
    └── example-session.md         # Annotated example session
```

## First Session

The onboarding takes about 15 minutes. The coach asks you:

- What you actually do (not your title)
- Your primary 90-day goal with specific metrics
- What energizes you and what drains you
- What you keep putting off (this becomes your first tracked pattern)
- What your body does when you're stuck (builds your somatic baseline)
- What tools you use (calendar, task tracker, goal tracker)

After onboarding, say "let's do a coaching session" and the 7-step session structure kicks in.

## The Memory System

This is what makes the coach different from a one-shot conversation.

**Profile** (`profile.md`): Who you are, what you're working on, your energy map, your data sources. Set during onboarding. Rarely changes.

**Patterns** (`patterns.md`): Behavioral patterns the coach observes over time. Each pattern tracks: first seen date, occurrence count, trigger, manifestation, and trajectory (getting better/worse/unchanged). Recurring patterns get promoted so the coach catches long-running avoidance.

**Working Memory** (`memory.md`): Tiered memory with built-in decay:
- **Active Context** (last 2 weeks): full detail on recent commitments, patterns, and progress
- **Emerging Patterns** (2-6 weeks): compressed to one-liners with frequency counts
- **Historical** (6+ weeks): single-line archive for long-arc context

**Session Archives** (`sessions/`): Append-only log of every session. The coach reads the last 3 before each new session.

### Why Decay Matters

Without decay, memory becomes a wall of text that loses signal. With decay, recent context stays sharp while old context compresses naturally. But if an old pattern keeps recurring, it gets promoted back to Active. The coach can say "this is the same avoidance pattern from 6 weeks ago" because the system preserved it.

## Connecting Data Sources (Optional)

The coach works without any data sources. It works *better* with them. Connecting even one tool means the coach sees what you actually did, not just what you said you'd do.

### What You Can Connect

| Source | Why It Matters | Environments |
|--------|---------------|-------------|
| Calendar | Coach sees your open blocks, flags when nothing goal-aligned is scheduled | Claude Code (via script/API), Claude Desktop (paste schedule) |
| Task tracker | Coach pulls overdue items, stale work, blocked tasks | Claude Code (Linear CLI, Jira CLI), any environment (paste items) |
| Goal tracker | Coach tracks progress vs target, calculates gap | All environments (markdown file in project folder) |
| Git / activity log | Coach catches "building as hiding" patterns | Claude Code (git log command) |

### Calendar Setup (Claude Code)

A working Google Calendar script is included at `scripts/google-calendar.sh`. Setup:

1. Create a Google Cloud project and enable the Calendar API
2. Create OAuth 2.0 credentials (Desktop app type)
3. Add `http://localhost:3000/callback` as an authorized redirect URI
4. Get a refresh token (any OAuth2 flow requesting `calendar.readonly` scope)
5. Create `scripts/.env` with your credentials:
   ```
   GOOGLE_CLIENT_ID=your_client_id
   GOOGLE_CLIENT_SECRET=your_client_secret
   GOOGLE_REFRESH_TOKEN=your_refresh_token
   ```
6. Edit the `CALENDARS` array in the script with your email addresses
7. Test: `bash scripts/google-calendar.sh 2`
8. Add to `.coach/profile.md` Data Sources:
   ```
   | Calendar | bash scripts/google-calendar.sh 2 | Next 48hrs of events |
   ```

### Calendar (Claude Desktop / Cowork)

No API needed. At the start of each session, paste your calendar for the day. Or just tell the coach what your schedule looks like. It adapts.

### Task Tracker

**Claude Code with Linear:** Install the Linear CLI. Add to your profile:
```
| Tasks | linear issue list --mine --status "In Progress,Todo" --limit 20 | Active work items |
```

**Any environment:** Tell the coach your active tasks at the start of the session. Or paste from your tracker. The coach writes commitments into its own memory either way.

### Goal Tracker

If you don't track your goal anywhere, the onboarding offers to create a simple markdown file:

```markdown
# Goal Tracker — [Goal Name]
Target: [specific metric]
Deadline: [date]
Current: [starting point]

## Weekly Log
| Week | Progress | Actions Taken | Notes |
|------|----------|--------------|-------|
```

This lives in your project folder. The coach reads and updates it with you each session. Works in every environment.

### Git / Activity Feed (Claude Code only)

```
| Git activity | git log --oneline --since="24 hours ago" --all | What was actually built |
```

Catches the pattern where comfortable work (code, docs, tooling) displaces uncomfortable work (outreach, hard conversations, sales).

## How Sessions Work

Each session follows a 7-step structure:

1. **Data Gathering** — Coach silently reads your data sources and memory
2. **Body Check-in** — "What's happening in your body?" (not optional)
3. **Accountability Review** — Previous commitments: green, red, or partial
4. **Goal Check** — Progress toward your primary goal, gap to target
5. **Calendar Scan** — Today's schedule, open blocks, top goal for open time
6. **Issue Surfacing** — Overdue items, stale work, blocked items
7. **Commitments + One Push** — 3-5 specific commitments, then one uncomfortable action to close

## The Coaching Frameworks

| Framework | Best For |
|-----------|---------|
| **Mochary Method** | Accountability loops, energy management, overcoming procrastination |
| **Bill Campbell** | Courage, tough conversations, priority clarity |
| **Marshall Goldsmith** | Stopping bad habits, daily self-assessment |
| **Michael Bungay Stanier** | Asking better questions, staying curious |
| **Jerry Colonna** | Pattern interrupts, radical ownership, inner work |

The coach selects the right framework for the moment. You don't need to know which one it's using.

## Somatic Awareness

Every session starts with a body check-in. This isn't therapy. It's data.

Over time, the coach builds a somatic baseline: what your body signals mean for you. Tightness before a hard conversation. Openness on high-execution days. A knot in the stomach before a pricing call.

The coach correlates body signals with patterns: "Last time you felt that, it was before the pricing conversation. What are you avoiding today?"

## Inner Work Support

The coach references these practices when relevant, not as defaults:

- **Internal Family Systems (IFS):** Naming internal "parts" that drive behavior (the achiever, the protector, the people-pleaser)
- **Identity / Values / Behaviors (IVB):** Daily practice of naming who you are, what matters, and one action that proves it
- **Mindfulness and breathing:** 30-second resets when activated
- **Conscious Leadership:** Above/below the line awareness, drama triangle recognition

## Customization

**Change the coaching focus:** Edit `SKILL.md` to adjust the session structure or priority ordering.

**Add frameworks:** Edit `frameworks.md` to add coaching approaches that resonate with you.

**Adjust the voice:** Edit `voice.md` to match how you want to be coached. More warmth. More edge. Your call.

**Change session structure:** The 7-step structure is a starting point. Add, remove, or reorder steps.

## Contributing

Found a framework that should be included? Built an integration for a tool? Open a PR. The goal is a coaching system that gets better as more people use and extend it.

## License

CC BY-NC 4.0. Free to use, modify, and share for personal and non-commercial purposes. You may not sell this, offer it as a paid service, or bundle it with commercial products. For commercial licensing, contact willchat@brightleaventures.com.
