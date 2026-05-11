# Ollama AI Template for 42helv

Deploy your own LLM with OpenAI-compatible API.

## Features
- OpenAI-compatible API (`/v1/chat/completions`)
- Supports Llama 3.2, Mistral, Phi, Gemma
- GPU acceleration ready
- 11434 API port

## Quick Start

```bash
# Pull and run
docker run -d -p 11434:11434 --gpus all -v ollama-models:/models ollama/ollama:latest

# Test the API
curl http://localhost:11434/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{"model": "llama3.2", "messages": [{"role": "user", "content": "Hello!"}]}'
```

## Models
- `llama3.2` - Default (7B params, general purpose)
- `llama3.2:3b` - Lighter version
- `mistral` - Code & reasoning
- `phi` - Small, fast model

## Environment
- `OLLAMA_MODELS` - Model storage path
- `OLLAMA_HOST` - API bind address