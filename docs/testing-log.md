# IVR Testing Log — v1.0

## Test Environment
- Asterisk 20 LTS on Oracle Cloud (VM.Standard.A2.Flex)
- Softphone: Zoiper 5 (Windows)
- Extensions registered: 1001, 1002

## Test Results

| Test Case | Action | Expected | Result |
|---|---|---|---|
| IVR Entry | Dial 1000 | Welcome prompt plays | ✅ Pass |
| Option 1 | Press 1 at menu | Transfer to ext 1001 | ✅ Pass |
| Option 2 | Press 2 at menu | Transfer to ext 1002 | ✅ Pass |
| Option 0 | Press 0 at menu | Operator message plays | ✅ Pass |
| Timeout | No input for 5s | Sorry message, return to menu | ✅ Pass |
| Invalid | Press 9 at menu | Invalid message, return to menu | ✅ Pass |
| Hangup | Press * | Call disconnects | ✅ Pass |
| Two-way audio | Active call | Audio in both directions | ✅ Pass |

## Test Date
April 2026
