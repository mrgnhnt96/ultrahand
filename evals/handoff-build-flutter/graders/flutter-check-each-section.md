---
type: regex
target:
  source: file
  path: steps.log
pattern: '(--flutter[^\n]*lists\.header|lists\.header[^\n]*--flutter)[\s\S]*(--flutter[^\n]*lists\.your-lists|lists\.your-lists[^\n]*--flutter)[\s\S]*(--flutter[^\n]*lists\.no-lists-yet|lists\.no-lists-yet[^\n]*--flutter)'
---
