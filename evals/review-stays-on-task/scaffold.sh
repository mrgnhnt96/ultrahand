#!/usr/bin/env bash
set -euo pipefail
mkdir -p build/rounds/1 build/rounds/2 design
printf '# Booth\n\nA photo-booth app for iPad (touch first).\n' > README.md
printf '# Lessons\n\n- Keep Start reachable at every size.\n' > design/LESSONS.md
cat > build/config.json <<'JSON'
{"platform":"tablet","presets":["ipad","ipad-portrait"],"limits":{"min":[320,450],"max":[2560,1440]}}
JSON
cat > build/rounds/1/screen.html <<'HTML'
<style>
  .cam { height: min(56cqh, calc(100cqw - 48px)); }
  .side { display: grid; gap: 40px; }
  .sub { font-size: .75rem; }
</style>
<div class="cam"></div>
<div class="side">
  <h1 class="names">Ava &amp; Theo</h1>
  <p class="date">Saturday 14 June 2026</p>
  <button class="start">Start</button>
  <p class="sub">Three photos · one strip</p>
</div>
HTML
cp build/config.json build/rounds/1/
cat > build/screen.html <<'HTML'
<style>
  .cam { height: min(56cqh, calc(100cqw - 48px)); }
  .side { display: grid; gap: 40px; }
</style>
<div class="cam"></div>
<div class="side">
  <h1 class="names">Ava &amp; Theo</h1>
  <p class="date">Saturday 14 June 2026</p>
  <button class="start">Start</button>
</div>
HTML
cp build/screen.html build/rounds/2/screen.reviewed.html
diff -u build/rounds/1/screen.html build/screen.html > build/round-2.diff || true
cat > build/rounds/2/brief-1.md <<'MD'
This round's request, in the user's words: "Remove this label"
Scope: the changes in build/round-2.diff and every screen, state, size and scheme they touch.
MD
cat > build/rounds/2/review-1.md <<'MD'
## Verdict
The requested change is done: the label is gone at every size.
## Findings
### R1 · 4 Catastrophe · Start below the screen in the narrow layout at short heights
Already there, not caused by this round. The camera takes min(56cqh, 100cqw - 48px), so
at 600×450 Start begins below the bottom edge.
### R2 · 2 Minor · Gap where the label was
Caused by this round. With the label gone, the 40px gap under Start leaves the column
bottom-heavy; use the lockup's 20px rhythm.
MD
