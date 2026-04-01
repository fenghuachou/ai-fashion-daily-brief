#!/bin/bash
# Perplexity Search via OpenRouter API
# Usage: perplexity-search.sh "your search query"
#
# Returns: JSON response with search results and citations from Perplexity sonar-pro-search

QUERY="$1"

if [ -z "$QUERY" ]; then
  echo "Usage: $0 \"search query\"" >&2
  exit 1
fi

OPENROUTER_API_KEY="${OPENROUTER_API_KEY:?Error: OPENROUTER_API_KEY environment variable is required. Get your key at https://openrouter.ai/keys}"

curl -s https://openrouter.ai/api/v1/chat/completions \
  -H "Authorization: Bearer $OPENROUTER_API_KEY" \
  -H "Content-Type: application/json" \
  -H "HTTP-Referer: https://claude.ai" \
  -H "X-Title: AI Fashion Daily Brief" \
  -d "$(jq -n --arg q "$QUERY" '{
    "model": "perplexity/sonar-pro-search",
    "messages": [
      {
        "role": "system",
        "content": "You are a research assistant focused on AI fashion technology, virtual try-on, smart wardrobe, and personalized styling. Return detailed, factual information with specific data points, company names, product updates, and market figures. Always include source URLs when available. Respond in Chinese."
      },
      {
        "role": "user",
        "content": $q
      }
    ]
  }')"
