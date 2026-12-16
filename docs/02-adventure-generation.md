# Adventure Generation with Ollama: Ready-to-Use Prompts

## Overview

This chapter provides 15+ ready-to-use prompts for generating complete TTRPG adventures using your local Ollama setup. All prompts work with the Llama 2 model or your custom-trained DM model. No API keys, no data leaves your machine.

## Prompt Categories

### 1. Three-Room Dungeon Generator

```bash
ollama run llama2 "Generate a three-room dungeon encounter. For each room, describe: 1) The room's physical appearance and atmosphere, 2) Any monsters or inhabitants with their stats and abilities, 3) Environmental hazards or traps, 4) The room's connection to other rooms, 5) Treasure or loot found in the room. Format as a GM-ready encounter map."
```

### 2. Open-World Starting Hook

```bash
ollama run llama2 "Generate a compelling open-world starting hook for a fantasy TTRPG. Include: a) The protagonist's starting location and circumstances, b) An immediate problem or opportunity, c) Three distinct factions the player can interact with, d) A mystery or hook that could drive the first session, e) Three rumormongers with conflicting information. Format as a one-page adventure starter."
```

### 3. Dark Forest Encounter

```bash
ollama run llama2 "Generate a dark forest encounter with: 1) Three distinct monster types with abilities, 2) Hidden secrets or locations, 3) A central mystery or object, 4) Environmental conditions affecting combat, 5) Potential allies or neutral parties. Present as a ready-to-run encounter."
```

### 4. City Intrigue Plot

```bash
ollama run llama2 "Generate a city intrigue plot involving: 1) Three competing factions with distinct goals, 2) A central conflict or assassination plot, 3) Three NPCs with secrets the players can discover, 4) Locations critical to the intrigue, 5) Potential betrayals and alliances. Format as a plot outline usable for multiple sessions."
```

## Prompt Templates You Can Mix and Match

### The "Plot Seed" Template

```
Generate a plot seed for a TTRPG campaign with:
- A primary antagonist and their motivation
- A secret the antagonist wants to keep hidden
- Three potential allies for the players
- Three potential enemies or obstacles
- A campaign premise in 2-3 sentences
- Three adventure hooks that flow from the premise
```

### The "Location Generator" Template

```
Generate a detailed location for a TTRPG including:
- Name and type (tavern, ruin, noble estate, etc.)
- Physical description (3-5 paragraphs)
- Key inhabitants (3+ NPCs with names and roles)
- Hidden secrets (3+ mysteries or treasures)
- Quests or plot hooks associated with this location
- Potential complications or twists
```

## Refinement Techniques

### Adding Specificity

Make prompts more effective by adding genre specifics:

```
Fantasy: "Generate a fantasy adventure..."
Sci-Fi: "Generate a sci-fi starship mystery..."
Horror: "Generate a horror investigation..."
Modern: "Generate a modern-day conspiracy..."
```

### Controlling Output Length

```
Keep the description under 500 words. Format as a single-page adventure handout.
```

### Specifying Audience

```
Suitable for 4-level 1 players in their first session. Content should be accessible and engaging for beginner players.
```

## Combining Prompts for Complete Adventures

### The Complete 4-Part Adventure Generator

Run these in sequence to build a complete adventure:

1. **Hook**: Generate the inciting incident
2. **Rise**: Add complications and obstacles
3. **Climax**: Design the final confrontation
4. **Resolution**: Create the aftermath and rewards

Example sequence:

```bash
# Step 1: The hook
ollama run llama2 "Generate a murder mystery hook set in a medieval town. Include a dead body, 3 suspects, and a mysterious artifact."

# Step 2: The location
ollama run llama2 "Generate the town tavern where the heroes first gather. Include 3 patrons with secrets, a bartender with knowledge, and a hidden room."

# Step 3: The antagonist
ollama run llama2 "Generate a detailed villain with motivation, signature scheme, lair description, and minions."
```

## Privacy and Creative Control

Since all generation happens locally:

- **Your campaign data stays private**: No worldbuilding notes, NPCs, or plot ideas ever leave your machine
- **Full creative control**: Prompts are fully customizable to your campaign setting
- **No censorship**: Generate any content appropriate for your table
- **Zero cost**: Unlimited generation after the one-time Ollama installation

## Next Steps

Proceed to the NPC creation docs for prompts and techniques for generating memorable non-player characters.