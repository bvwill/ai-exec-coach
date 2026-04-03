# Coach Onboarding — Setup Interview

> Run this on first use or when `.coach/profile.md` is empty. This interview builds the coaching profile that all future sessions draw from.

---

## How This Works

You're about to set up your AI executive coach. This takes about 15-20 minutes. I'll ask you questions, then build your coaching profile from your answers. You can update any of this later.

There are three parts:
1. **Who you are** (role, goals, what you're building)
2. **How you work** (energy, patterns, what you avoid)
3. **What tools you use** (so the coach can read your actual data)

I'll ask one question at a time. Take your time. The more specific you are, the better the coach gets.

---

## Part 1: Identity and Goals

Ask these questions one at a time. Wait for each answer before proceeding.

1. **"What do you do? Not your title. What do you actually spend your days doing?"**
   - Looking for: their real work, not their LinkedIn headline

2. **"What's the one thing you're trying to make happen in the next 90 days? Be specific."**
   - Looking for: a concrete goal with a timeline. If they say something vague ("grow the business"), push: "What does that look like in numbers? Revenue? Users? A specific milestone?"

3. **"What would hitting that goal change for you?"**
   - Looking for: the motivation underneath the goal. This matters for when they're stuck later.

4. **"Who else is involved? Who are you accountable to, working with, or trying to reach?"**
   - Looking for: key people in their ecosystem. These become the Relationship Arcs table.

5. **"What's the thing you know you should be doing but keep putting off?"**
   - Looking for: their primary avoidance pattern. This is often the most valuable coaching territory.

---

## Part 2: Energy and Patterns

6. **"Walk me through a perfect work day. What energizes you? Where do you lose energy?"**
   - Looking for: their energy map. What's green (energizing), what's red (draining). This tells the coach where they'll naturally gravitate and where they'll resist.

7. **"When you procrastinate, what do you procrastinate on? And what do you do instead?"**
   - Looking for: the avoidance pattern and the hiding behavior. "I avoid sales calls and instead reorganize my project board" is a complete behavioral pattern.

8. **"Think about the last time you felt stuck. What was happening? What did it feel like in your body?"**
   - Looking for: their somatic baseline. Some people feel it in their chest, shoulders, stomach. This becomes the reference point for future body check-ins.

9. **"What does your inner critic sound like? When it's loud, what does it say?"**
   - Looking for: the internal narrative that drives self-sabotage. This maps to Colonna's "loyal soldier" and IFS parts work. Don't use the frameworks yet. Just listen.

10. **"If a coach gave you permission to do one thing you've been holding back from, what would it be?"**
    - Looking for: the ceiling they've placed on themselves. This is where the coach will push.

---

## Part 3: Tools and Data Sources

11. **"Where do you track your tasks and to-dos? (Linear, Jira, Notion, Todoist, Apple Reminders, sticky notes, nowhere)"**

12. **"Do you have a calendar that Claude can read? (Google Calendar via API, Outlook, iCal file, no)"**
    - If yes, explain how to set up calendar access. See the setup guide for API/CLI options.

13. **"Do you track progress toward your goal anywhere? (spreadsheet, dashboard, doc, no)"**
    - If no: "Want me to create a simple goal tracker file you can update? The coach reads it each session."

14. **"Any other data sources the coach should read? (email stats, CRM, publishing schedule, git repos, project boards)"**

---

## Building the Profile

After the interview, write `.coach/profile.md`:

```markdown
# Coach Profile

## Who
- Name, role, context

## Work
- Primary work, secondary work, key projects

## Primary Goal
- The 90-day goal with specific metrics
- Why it matters
- Current progress

## Energy Map
- Green (energizing): [from Q6]
- Red (draining): [from Q6]

## Key People
| Person | Role | Status |
|--------|------|--------|

## Data Sources
| Source | How to Access | What It Contains |
|--------|--------------|------------------|

## Avoidance Pattern (initial)
- What they avoid: [from Q5, Q7]
- What they do instead: [from Q7]
- How it feels: [from Q8]

## Inner Narrative
- [from Q9]

## The Push
- [from Q10]
```

Initialize `.coach/patterns.md` with:
- The avoidance pattern from Q5/Q7 as the first Active Pattern (first-seen: today, occurrences: 1, from onboarding)
- A somatic baseline from Q8

Initialize `.coach/memory.md` with:
- Core Identity section from profile
- Active Context: "Onboarded [date]. Primary goal: [goal]. First session pending."
- Empty Emerging Patterns and Historical sections

Save all three files. Then tell them:

**"Your coach is set up. Here's what I built:**
- **Profile:** [one-line summary of who they are and their goal]
- **First pattern identified:** [the avoidance pattern from Q5/Q7]
- **Data sources configured:** [list what's connected]

**Next time you start a session, the coach will read your data, check your memory, and pick up where we left off. Run `/coach` to start your first session."**

---

## Optional Deep Dives

If the user has more time or wants to go deeper, offer these:

### Coaching Framework Selection
"The coach draws from 5 frameworks. Based on what you've told me, here's what I'd lean on most for you:
- [Framework 1]: because [reason based on their answers]
- [Framework 2]: because [reason]

Want to adjust this? Or should we let it emerge over the first few sessions?"

### Goal Tracker Setup
If they don't track their goal anywhere, offer to create a simple markdown tracker:
```markdown
# Goal Tracker — [Goal Name]
Target: [specific metric]
Deadline: [date]
Current: [starting point]

## Weekly Log
| Week | Progress | Actions Taken | Notes |
|------|----------|--------------|-------|
```

### Calendar Connection
If they use Google Calendar and want to connect it:
"You can set up a script to pull your calendar data. The coach reads it at the start of each session to know what your day looks like. Here's how:
1. Set up Google Calendar API credentials
2. Create a shell script that queries the API
3. Add the script path to your profile

The setup guide in README.md walks through this step by step."
