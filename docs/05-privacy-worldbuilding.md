# Privacy-Conscious Worldbuilding with Ollama

## Why Local Worldbuilding Matters

Traditional AI worldbuilding requires API keys and sends your campaign data to third-party servers. This creates risks: your original settings, plots, and secrets could be exposed in breaches or used to train future models. Costs add up quickly at $0.002-$0.10+ per token. Services can change pricing or shut down, breaking your workflow. Some platforms filter content, limiting creative control.

## The Local-First Advantage

With Ollama, everything stays on your machine. Your worldbuilding notes, NPC databases, and adventure logs never leave your hardware. No ongoing costs after installation. Complete creative control without censorship. Your campaign lore is fully yours — 100% ownership, zero platform dependence.

## Installation and Setup

```bash
# Install Ollama
curl -fsSL https://ollama.com/install.sh | sh
ollama serve

# Pull genre-appropriate models
ollama pull llama2          # Balanced fantasy storytelling
ollama pull mythomax-l2-13b  # Creative, lyrical prose
ollama pull codellama       # Logical, systematic worldbuilding
ollama pull llama2:7b       # Fast generation for quick prompts
```

## Worldbuilding Knowledge Base

Organize your setting in markdown for easy Ollama reference:

```markdown
# World: Eberos

## Core Concept
A dying world where magic is fading and kingdoms war over diminishing resources.

## Major Factions
- The Iron Covenant: Technocratic faction seeking to preserve magic through engineering
- The Wilderkin: Nomadic groups who draw power from nature's remnants
- The Court of Glass: Aristocratic rulers who trade in memories and secrets

## Magic System
"Resonant magic" — spells powered by attuning to living crystals, which are becoming increasingly rare.

## Key Locations
- Ardent: City of crystal spires where the Iron Covenant operates
- The Withered Forest: Where the last wild magic flows
- Skullport: Underground market for forbidden magic and artifacts

## Current Plot Threads
1. The Crystal Heist (active) — Someone's stealing the last resonant crystals
2. The Memory Court (active) — Political intrigue over who remembers what
3. The Withering (resolved) — The forest's decline was halted at great cost
```

Load your world for context-aware generation:

```bash
ollama run llama2 "Refer to the world knowledge base above. Generate a new NPC faction that fits the established lore, magic system, and existing factions."
```

## Prompt Categories

### Geography

```
Using the world knowledge base above, generate a new region with: name, geographical features, climate, resources, inhabiting civilizations, 3 points of interest, one environmental mystery. Format as a region description.
```

### Culture

```
Using the world knowledge base above, develop the culture of [people] with: core values, social hierarchy, 3 customs, artistic expressions, taboos, relations with neighbors, one cultural holiday. Format as a cultural guide.
```

### History

```
Using the world knowledge base above, generate a historical event from [era] that shaped the current world: date, factions involved, catalyst, immediate consequences, long-term effects, lingering mystery, how it's remembered today. Format as a timeline entry.
```

### Factions

```
Using the world knowledge base above, create a new organization with: name, founding principles, primary goal, membership structure, public face vs hidden agenda, key resources, 3 notable members, one secret ritual. Format as a faction dossier.
```

## Maintaining Consistency

Always reference established elements:

```bash
ollama run llama2 "Refer to these established elements: [list 3-5 key facts]. Generate new content fully consistent with these facts. Never contradict anything established."
```

Create a "Lore Master" custom model:

```modelfile
FROM llama2
SYSTEM You are a worldbuilding assistant maintaining strict consistency with all established TTRPG campaign lore. Never contradict previously established facts. Honor the tone, genre, magic system, factions, and geography of the campaign setting. Build upon existing elements rather than creating isolated disconnected content.
```

Build: `ollama create privacy-dm -f ~/Modelfile`

## Data Ownership and Portability

All generated content belongs to you. Since everything is plain text markdown:

- **Backup**: `tar -czf campaign-backup-$(date +%Y%m%d).tar.gz docs/`
- **Git version control**: Track changes to your worldbuilding
- **Portable**: Copy markdown files to any machine, continue with Ollama

Your campaign is 100% portable — no platform lock-in, no subscription required.

## Next Steps: Static HTML Generation

Your Markdown docs can be transformed into a publishable static HTML site. Learn how in the next section.