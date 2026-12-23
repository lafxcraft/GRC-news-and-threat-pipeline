# AI decision record

Last checked: 2026-12-22. Free tiers and model names change often, so re-check before relying on this.

## Context
The pipeline reads public cyber news (RSS) and asks an AI model to help label it for a GRC team.
n8n and PostgreSQL run locally in Docker. Only the AI call leaves the laptop.

## Options
| Option | Pros | Cons |
|--------|------|------|
| Groq free plan (cloud API) | No card, fast, OpenAI-compatible, works on any laptop | Request and token limits; prompts leave the laptop |
| Gemini API free tier | Strong models, OpenAI-compatible endpoint | Google states free-tier content may be used to improve its products |
| OpenRouter free models | Many models, one key | About 50 requests a day on free models |
| Local model (Ollama, 3B to 4B) | Private, no limits | Needs RAM, slower without a GPU, less accurate |
| GitHub Models | n/a | Retired on 2026-07-30 |

## Decision
Use Groq with `llama-3.1-8b-instant`, temperature 0. Keep provider, URL and model in one block in the
"Build prompt" node so they can be swapped (Gemini or Ollama) without redesigning the workflow.

## Data sent
Public article title and a summary cut to 300 to 1000 characters. Never credentials, internal documents,
customer data or personal information.

## Limits
Groq's documentation lists base limits of 10 requests per minute, 100 per day and 8,000 tokens per minute
for several models. My own limits from console > Settings > Limits:

- Model: ____________  Requests/min: ____  Requests/day: ____  Tokens/min: ____  Tokens/day: ____

## Controls
- API key stored only in an n8n credential (encrypted with N8N_ENCRYPTION_KEY), never in Git.
- Article text is wrapped in `<article>` tags and the system prompt says it is untrusted data.
  This is a mitigation, not a guarantee. Session 5 tests it with malicious sample articles.
- AI output is a suggestion: a human reviews before anything is acted on.
- Prompts are versioned in `prompts/`.

## Consequences
- Requests are paced (one every 7 seconds) with retry on failure.
- Session 4: put several articles in one request to stay under the daily cap.
- If a key leaks: revoke it in the Groq console, create a new one, update the n8n credential.
