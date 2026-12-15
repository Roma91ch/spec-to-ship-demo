# spec-to-ship-demo

A small SwiftUI app (TipSplit, iOS 26, Swift Testing) that shows one real [spec-to-ship](https://github.com/Roma91ch/spec-to-ship) run: an invented feature taken from idea to specification, issues and pull requests.

The workflow was installed with `install.sh --pack ios --agent claude-code` and bootstrapped with `workflow-init` ([PR 1](https://github.com/Roma91ch/spec-to-ship-demo/pull/1)).

## The run

| Step | Where |
| --- | --- |
| Spec: tip presets with round-up, five requirements | [umbrella issue 3](https://github.com/Roma91ch/spec-to-ship-demo/issues/3), behavior doc [docs/tip-presets-behavior.md](docs/tip-presets-behavior.md) |
| Three child issues with blocking edges | [4](https://github.com/Roma91ch/spec-to-ship-demo/issues/4), [5](https://github.com/Roma91ch/spec-to-ship-demo/issues/5), [6](https://github.com/Roma91ch/spec-to-ship-demo/issues/6) |
| Plan comments, one per child | the `<!-- plan v1 -->` comment on each child |
| Child pull requests into the feature branch | [7](https://github.com/Roma91ch/spec-to-ship-demo/pull/7), [8](https://github.com/Roma91ch/spec-to-ship-demo/pull/8), [9](https://github.com/Roma91ch/spec-to-ship-demo/pull/9) |
| Final pull request with the criterion-to-evidence map | the pull request from `feature/tip-presets` to `main` |

Each pull request states `Rules changed: R…` and maps every acceptance criterion to a test or an observation. `scripts/workflow-check trace docs/tip-presets-behavior.md` fails a rule that names no test.

## Run it

```
scripts/test
```
