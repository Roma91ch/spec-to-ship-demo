# Project

Read by every workflow skill. Keep it short; facts only.

## Project configuration

```
build:            xcodebuild -project TipSplit.xcodeproj -scheme TipSplit -destination 'platform=iOS Simulator,name=iPhone 17,OS=latest' build
test command:     scripts/test
format:           none
minimum runtime:  iOS 26.0
review.command:   none
review.bots:      none
worktree.root:    ../spec-to-ship-demo-worktrees
stack pack:       ios
skill map:        .agents/packs/ios/skill-map.md
```

## Checks

- `scripts/test`
- `scripts/workflow-check`

## Skill map

| Technology | Skill |
| --- | --- |
| Behavior docs, specs, issue prose | `writing-for-agents` (optional, third-party) |

## Spec

- Behavior docs: `docs/`
- ADRs: `docs/adr/`
- Glossary: `GLOSSARY.md`
- Test conventions: Swift Testing in `TipSplitTests/`, `makeSUT()` over shared setup.

## Tracker notes

Labels are the eight `status:*` lifecycle labels. No review bots: `review-pr` is the reviewer.
