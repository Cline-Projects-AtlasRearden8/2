# Campaign Tracking with Ollama: Managing Ongoing TTRPG Campaigns

## Introduction

Running a long-term TTRPG campaign involves tracking numerous elements: plot threads, character arcs, session notes, loot accumulation, faction statuses, and timeline continuity. This chapter provides systems and prompts for tracking campaigns entirely locally with Ollama, ensuring your campaign data never leaves your machine.

## Campaign Data Organization System

### The Campaign Ledger

Maintain a structured campaign ledger that Ollama can reference. Create a master markdown file with these sections:

```markdown
# Campaign: [Campaign Title]

## Current Party
- [PC Name] - [Class/Role] - Player: [Name]
- [PC Name] - [Class/Role] - Player: [Name]
- [PC Name] - [Class/Role] - Player: [Name]
- [PC Name] - [Class/Role] - Player: [Name]

## Active Plot Threads
1. [Thread title] - Status: [active/resolved/abandoned] - Priority: [high/medium/low]
2. [Thread title] - Status: [active/resolved/abandoned] - Priority: [high/medium/low]
3. [Thread title] - Status: [active/resolved/abandoned] - Priority: [high/medium/low]

## Key Factions
- [Faction Name] - Goals: [description] - Status: [friendly/neutral/hostile]
- [Faction Name] - Goals: [description] - Status: [friendly/neutral/hostile]
- [Faction Name] - Goals: [description] - Status: [friendly/neutral/hostile]

## Current Session
- Session number: [XX]
- Date played: [YYYY-MM-DD]
- Location: [setting location]
- Primary objective: [description]
- Cliffhanger: [ending note]
```

Load this ledger when generating session content:

```bash
ollama run llama2 "Refer to the current session ledger above for campaign context. Generate the next session's opening scene based on where we left off."
```

## Session Note Templates

### The "Pick Up Where We Left Off" Prompt

```
Current campaign state: [summarize current plot threads, active factions, party status]
Last session ended with: [cliffhanger description]
This session's goals: [player objectives or DM goals]
Ask me: [questions to players or system to resolve]

Generate a complete session opening including:
1. How the party responds to the cliffhanger
2. A scene-setting description
3. 1-2 immediate opportunities for player agency
4. A complication or twist to drive the session forward
5. Hooks for the rest of the session
Format as a GM session notes handout.
```

### The "Session Summary" Prompt

```
Summarize this TTRPG session for campaign tracking. Include:
- Primary activities and accomplishments
- Plot threads advanced or introduced
- Changes to faction standings
- New equipment, gold, or resources acquired
- Character advancements or notable roleplay moments
- Unresolved questions or cliffhangers
Format as a concise campaign ledger update (under 300 words).
```

## Plot Thread Tracking

### Thread Lifecycle Prompt

```
I need to track the lifecycle of a campaign plot thread. Current status:
- Thread name: [e.g., "The Shadow Cult"]
- Current status: [active/resolved/abandoned]
- Last mentioned: [session number or date]
- Key participants: [characters/factions involved]
- Current lead/direction: [where the thread is heading]

Generate a progress update for this thread including:
- What happened since last session
- New leads or complications introduced
- Status change (if any)
- Upcoming milestones
Format as a campaign ledger entry.
```

### Multi-Thread Weaving

```
Weave together 3 active campaign plot threads into a cohesive scene. Threads:
1. [Thread 1 name and current direction]
2. [Thread 2 name and current direction]
3. [Thread 3 name and current direction]

Create a scene where all three threads intersect. Show how each thread's elements contribute to the emerging narrative. Format as a GM prep document.
```