# LLM Stack

An all-in-one Docker Compose config for providing access to local and external LLMs with multiple chat interfaces.

## Components

* [Caddy](https://github.com/caddyserver/caddy): Acts as central entrypoint for the whole stack
* [Ollama](https://github.com/ollama/ollama): Provides access to local LLM models
* [Bifrost](https://github.com/maximhq/bifrost): OpenAI compatible AI gateway for local Ollama provided models and upstream models
* Multiple ChatGPT-style web interfaces for interacting with the LLM models

### Models

Models are configured in `bifrost_config.json` and addressed as `provider/model`.

* Local (via [Ollama](https://ollama.com/search))
    * ollama/gemma4:26b
    * ollama/llama3.1:8b
    * ollama/qwen3.5:27b
    * ollama/gpt-oss:20b
* [OpenAI](https://developers.openai.com/api/docs/models)
    * openai/gpt-6.2-sol
    * openai/gpt-6.1-terra
    * openai/gpt-6-luna
* [Anthropic](https://platform.claude.com/docs/en/about-claude/models/overview)
    * anthropic/claude-opus-5-5
    * anthropic/claude-sonnet-5-5
    * anthropic/claude-haiku-5-5

### Chat Frontends

* [Open WebUI](https://github.com/open-webui/open-webui)
* [AnythingLLM](https://github.com/Mintplex-Labs/anything-llm)

## Getting Started

### Prerequisites

* Docker
* Docker Compose
* Git

### Setup

1. Clone this repository
1. Copy the default config `cp env.default .env` and `cp anythingllm.env.default .anythingllm.env`
1. Edit `.env` and add the relevant API keys, a `BIFROST_VIRTUAL_KEY` (must start with `sk-bf-`),
   `BIFROST_ENCRYPTION_KEY` and the Bifrost dashboard credentials
1. Start the Docker Compose configuration: `docker compose up`
1. Access the Bifrost dashboard at `http://localhost:3000`
