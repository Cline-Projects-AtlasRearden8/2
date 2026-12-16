#!/bin/bash
# Generate a TTRPG adventure using local Ollama (no API keys required)
# Usage: ./generate-adventure.sh

if ! command -v ollama &> /dev/null; then
    echo "Ollama is not installed. Install from https://ollama.com"
    exit 1
fi

# Check if a model is available
MODEL=$(ollama list 2>/dev/null | grep -o '^[^*]*[*]*' | head -1 | awk '{print $1}')
if [ -z "$MODEL" ]; then
    echo "No Ollama models available. Pull a model first: ollama pull llama2"
    exit 1
fi

PROMPT="${1:-"Generate a three-room dungeon adventure hook with unique monsters and treasure"}"

echo "Generating adventure with $MODEL..."
echo "Prompt: $PROMPT"
echo ""
echo "--- ADVENTURE GENERATION OUTPUT ---"
ollama run "$MODEL" "$PROMPT"
echo "--- END OF ADVENTURE ---"