# dm-ai-worldbuilding-handbook

Substantive beginner manual (Markdown docs/ + static HTML site/) for TTRPG Dungeon Masters and board game creators using AI for adventure generation, NPC creation, and campaign tracking. Step-by-step local LLM setup with Ollama, privacy-conscious worldbuilding, and sample prompts. No API keys required.

Credits: Asdale Dynamics, LLC

## Usage

Copy-paste these commands to get started:

```bash
# Clone the repository
git clone https://github.com/dylanasdale/dm-ai-worldbuilding-handbook.git

# Change into the project folder
cd dm-ai-worldbuilding-handbook

# Install Ollama (local LLM setup — no API keys needed)
curl -fsSL https://ollama.com/install.sh | sh

# Pull a recommended model
ollama pull llama2

# Generate your first adventure prompt
./generate-adventure.sh

# Build the static HTML site
npm run build
```

## License

MIT LICENSE — see LICENSE file for full text. Copyright (c) 2026 Asdale Dynamics, LLC.