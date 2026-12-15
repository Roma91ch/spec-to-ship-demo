---
status: implemented
umbrella: 3
---

# Tip presets behavior

Source of truth for umbrella #3. Each rule has a stable ID; the Test column names the test that proves it, or `manual: <evidence>`.

## Rules

| ID | Rule | Test |
| --- | --- | --- |
| R1 | A Tip Preset (0%, 10%, 15%, 20%) sets the tip as a share of the bill; the default is 15%. | `tipFollowsPreset` |
| R2 | The Total is bill plus tip; each person's Share is the Total divided by people. | `sharesTheTotal` |
| R3 | With Round-up on, each Share goes up to the next whole dollar and the screen shows the extra amount paid. | `roundUpRaisesEachShare` |
| R4 | The preset picker and Round-up toggle stay readable and usable at every Dynamic Type size up to AX5. | manual: AX5 simulator pass on the picker, tip and total rows (PR for #5); the Round-up toggle is laid out and readable at AX5 (simulator), its tap was not exercised on a device |
| R5 | An empty or zero bill shows no tip and a $0.00 Share. | `emptyBillHasNoTip` |

## Edge cases

| Case | Outcome |
| --- | --- |
| Loading, empty, error | R5; there is no failure state, the input is a number field. |
| Offline, slow network, permissions, privacy | N/A: the app is local and collects nothing. |
| Accessibility | R4. |
| Data migration, backward compatibility | N/A: no stored data. |
| Analytics | N/A: no telemetry. |
| Docs, tests | Each child updates this doc and its tests. |

## Decision log

- The default preset is 15%.
- Round-up rounds each Share up, so the group pays at least the Total; the surplus is shown, not hidden.
- Children #5 and #6 are serialized because both edit the split screen.
