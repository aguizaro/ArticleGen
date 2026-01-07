#!/bin/bash

API_URL="https://api.letsgeneratearticles.com/article/?category="
CATEGORIES=("business" "entertainment" "general" "health" "science" "sports" "technology")

RANDOM_CATEGORY=${CATEGORIES[$RANDOM % ${#CATEGORIES[@]}]}

LOG_DIR="/home/bitnami/ArticleGen/logs/generated"
mkdir -p "$LOG_DIR"

LOG_FILE="$LOG_DIR/generated_article_$(date +%Y-%m-%d_%H-%M-%S).log"

RESPONSE=$(curl -s "$API_URL$RANDOM_CATEGORY")

if [ -z "$RESPONSE" ]; then
  echo "ERROR: No response from API" >> "$LOG_FILE"
  exit 1
fi

echo "$RESPONSE" | /usr/bin/jq 'del(.response.urlToImage)' >> "$LOG_FILE" 2>&1
