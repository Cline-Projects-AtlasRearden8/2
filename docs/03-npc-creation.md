# NPC Creation with Ollama: Memorable Non-Player Characters

## Introduction

Non-player characters (NPCs) are the lifeblood of any TTRPG campaign. They provide quest givers, antagonists, allies, patrons, and the colorful background characters that make a game world feel alive. This chapter provides ready-to-use prompts for generating diverse, engaging NPCs entirely locally with Ollama.

## NPC Archetypes and Prompts

### 1. The Ruthless Antagonist

```bash
ollama run llama2 "Create a ruthless antagonist for a fantasy TTRPG. Include: full name and title, background/origin story, primary motivation (what they want most and why), three core beliefs driving their actions, signature method or signature crime, three minions or underlings with brief descriptions, their hidden vulnerability or weakness, and a personal item of emotional significance. Format as a complete antagonist statblock."
```

### 2. The Reluctant Ally

```bash
ollama run llama2 "Create a reluctant ally for a TTRPG party. Include: name and appearance, why they're reluctant to help, what would make them commit to the party, three skills or abilities they bring, two secrets they're hiding, one personal goal unrelated to the main quest, and one moment of genuine warmth or humor. Format as a ready-to-play character."
```

### 3. The Information Broker

```bash
ollama run llama2 "Create an information broker NPC for a city setting. Include: name, nickname, reputation, where they operate from, three types of information they can provide (and the cost for each), two rival brokers, one dangerous secret they're sitting on, and their preferred method of communication. Format as a city underworld contact."
```

## NPC Generation Templates

### The "Three-Question" Template

Generate a complete NPC by answering these three questions through the model:

1. **What does this character want?** (Their deepest desire)
2. **What stands in their way?** (Obstacles, enemies, circumstances)
3. **What would they sacrifice everything for?** (Their ultimate breaking point)

Prompt:

```
Generate a detailed NPC using the three-question method. Character is a [archetype] in a [setting]. Provide: name, appearance, three-word descriptor, primary desire, obstacle, sacrifice, and one unique quirk or mannerism. Keep it concise (under 200 words).
```

### The "Session-Ready" Template

```
Generate a session-ready NPC for immediate use at the gaming table. Include: name (with pronunciation guide), one-sentence concept, three key personality traits, two secrets the player characters can discover, one unique ability or resource, one personal hook the DM can use to involve this NPC in the adventure, and one-line dialogue example. Format as a quick reference card.
```

## Campaign-Specific NPC Creation

### Fantasy Kingdom Nobility

```
Generate a fantasy nobility NPC: royal title, family house history, current political position, two hidden ambitions, one public stance, one scandalous secret, three alliances, three enemies, and one item they possess of power or sentimentality. Format as a court NPC ready for courtly intrigue.
```

### Sci-Fi Crew Member

```
Generate a sci-fi crew member NPC: ship role, species/cultural background, personal history, reason for joining the crew, two skills they bring, one fear or phobia, one secret they keep from the crew, one personal item they never leave without. Format as a ship supplement character.
```

### Modern Conspiracy Theorist

```
Generate a modern-day conspiracy theorist NPC: full name, primary conspiracy theory they believe, how they acquired their beliefs, three "pieces of evidence" they cite (fabricated but convincing), two actual secrets they inadvertently know, one connection to a real organization, one plan they're executing. Format as a street-level contact.
```

## Mechanical Integration

### Stat Block Format (D&D 5e compatible)

```
NPC Name (Level/XP)
---
**Alignment:** [alignment]
**Attributes:** STR [score], DEX [score], CON [score], INT [score], WIS [score], CHA [score]
**Proficiencies:** [skills, weapons, armor]
**Features & Traits:** [special abilities]
**Combat:** AC [number], HP [dice], Attack [damage], Special abilities
**Role in encounter:** [description of tactical role]
```

### Point-Buy NPC Creation

```
Generate an NPC using a point-buy system with 15 points to distribute among six attributes (STR, DEX, CON, INT, WIS, CHA), starting at 8 base. Provide the final distribution and explain what character concept this supports.
```

## Generating NPC Parties

```
Generate a party of 4 NPCs who adventure together. For each NPC include: name, role in the party, primary motivation, one secret they share (or one secret they hide from each other), one synergy with another party member, and one conflict they have with another party member. All should be cohesive as a working unit. Format as a ready-to-run NPC party.
```

## Privacy Benefits of Local Generation

- **No third-party knowledge of your NPCs**: Your unique campaign characters remain your own
- **Unlimited iterations**: Generate 50 versions of the same NPC type without cost concerns
- **Customization to your setting**: Ensure lore consistency across all your campaign characters
- **Mechanical compatibility**: Generate stats compatible with your preferred TTRPG system

## Next Steps

Proceed to the campaign tracking docs for managing ongoing campaigns with AI assistance.