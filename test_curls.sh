#!/bin/bash
set -e

BASE_URL="http://localhost:3000/api/v1/screenings"

echo "1) Plagiarism"
curl -i -X POST "$BASE_URL" \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json' \
  -d '{"tool":"plagiarism","id":"task-1","content":"Sample manuscript text"}'

echo "\n\n2) Watchlist"
curl -i -X POST "$BASE_URL" \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json' \
  -d '{"tool":"watchlist","id":"task-2","authors":[{"name":"Jane Doe","email":"jane@example.com"}]}'

echo "\n\n3) AI Detection"
curl -i -X POST "$BASE_URL" \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json' \
  -d '{"tool":"ai_detection","id":"task-3","title":"Sample Title","content":"Some sample content"}'

echo "\n\n4) Repeat plagiarism to test duplicate-safe behavior"
curl -i -X POST "$BASE_URL" \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json' \
  -d '{"tool":"plagiarism","id":"task-1","content":"Sample manuscript text"}'

echo "\n\n5) Unknown tool"
curl -i -X POST "$BASE_URL" \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json' \
  -d '{"tool":"unknown","id":"task-4","content":"Sample manuscript text"}'
