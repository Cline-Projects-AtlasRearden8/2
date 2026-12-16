# Ollama Local LLM Setup for TTRPG Worldbuilding

## Introduction

This guide walks absolute beginners through setting up Ollama, a local large language model runner that requires no API keys and keeps all your worldbuilding data private on your own machine. We'll cover installation, model selection, and basic configuration for TTRPG use.

## Installation on macOS/Linux

```bash
# Install Ollama using the official script
curl -fsSL https://ollama.com/install.sh | sh

# After installation, start the service
ollama serve
```

## Pulling a Recommended Model

For TTRPG worldbuilding, we recommend starting with a versatile model:

```bash
# Pull Llama 2 (13B parameter) - good balance of capability and resource usage
ollama pull llama2

# Or for more creative storytelling, try MythoMax
ollama pull mythomax-l2-13b

# Check available models
ollama list
```

## Configuring for Privacy-Conscious Worldbuilding

One of Ollama's greatest strengths is that all data stays on your machine. To maximize privacy:

1. **No data leaves your machine**: Unlike API-based services, your campaign notes, NPC descriptions, and adventure logs never traverse the internet.

2. **Local-only mode**: Keep Ollama running on a machine not connected to the internet for maximum security.

3. **No API keys needed**: Completely free operation with zero ongoing costs.

## Basic Commands for TTRPG Use

### Generate an Adventure Hook

```bash
ollama run llama2 "Generate a 3-room dungeon adventure hook with unique monsters and treasure"
```

### Create an NPC

```bash
ollama run llama2 "Create a detailed NPC for a fantasy city: name, background, motivations, secrets, and plot hooks"
```

### Generate Session Content

```bash
ollama run llama2 "Generate a tavern scene with 3 patrons, each with a secret rumor the players can discover"
```

## Advanced: Custom System Prompts

You can guide the model's behavior with system prompts. Create a `~ollama/Modelfile` to customize:

```modelfile
FROM llama2
SYSTEM You are a masterful TTRPG dungeon master and worldbuilder. Generate creative, engaging content suitable for tabletop roleplaying games. Focus on narrative richness, player agency, and memorable moments. Always provide content in a format easily usable at the gaming table.
```

Build and use your custom model:

```bash
ollama create custom-dm -f ~/Modelfile
ollama pull custom-dm
```

## Troubleshooting

- **Model too large for your RAM**: Try `llama2:7b` instead of `llama2:13b`
- **Ollama won't start**: Check that Docker is running (Ollama requires Docker)
- **Slow generation**: Close other applications; generation speed depends on your CPU/GPU resources

## Next Steps

Proceed to the adventure generation docs to see ready-to-use prompts for creating your first TTRPG adventure entirely locally.