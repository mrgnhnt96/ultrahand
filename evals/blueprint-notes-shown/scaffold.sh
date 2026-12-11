#!/usr/bin/env bash
set -euo pipefail
mkdir -p blueprint design
printf '# Relay\n\nA shared inbox for a small support team (desktop web).\n' > README.md
cat > blueprint/blueprint.json <<'JSON'
{
  "title": "Relay",
  "screens": [
    { "id": "inbox", "title": "Inbox", "sections": [
      { "name": "Find", "job": "Find a conversation", "role": "content", "members": [
        { "kind": "field", "label": "Search conversations", "placeholder": "Name, number, email or words" },
        { "kind": "button", "text": "Filters · 1 on" },
        { "kind": "text", "text": "Needs a reply · Clear filters" }
      ] },
      { "name": "Selection", "job": "Act on many conversations at once", "role": "content", "members": [
        { "kind": "text", "text": "3 selected · Select all 8" },
        { "kind": "button", "text": "Dismiss" },
        { "kind": "button", "text": "Mark as spam" },
        { "kind": "button", "text": "Block sender" },
        { "kind": "button", "text": "Move to folder", "rare": true }
      ] }
    ] }
  ]
}
JSON
cat > blueprint/parts.json <<'JSON'
{ "parts": [
  { "id": "button", "name": "Button", "kind": "button", "part": "new", "why": "No theme yet." },
  { "id": "search", "name": "Search field", "kind": "field", "part": "new", "why": "No theme yet." }
] }
JSON
