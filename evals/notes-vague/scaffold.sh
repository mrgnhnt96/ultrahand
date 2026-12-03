#!/usr/bin/env bash
set -euo pipefail
# A project with ultrahand designs in it, so "the design" has something to point at.
mkdir -p design/event-setup
cat > design/LESSONS.md <<'MD'
# Design lessons

What this project's owner has taught the ultrahand skills. Format: ultrahand
`shared/learning/README.md`.
MD
echo '<!DOCTYPE html><title>Create event, in steps</title>' > design/event-setup/index.html
