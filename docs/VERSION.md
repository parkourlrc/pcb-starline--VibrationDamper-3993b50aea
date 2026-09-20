# Releases

| Tag | Meaning |
|-----|---------|
| `hw-a11` | PCB schematic/layout revision A11 (IPROPI 1.37k, D2, R6, routing complete) |
| `hw-a12` | A12: ACT1/ACT2 driver island placement cleanup + local re-route |
| `fw-0.1.0` | First firmware scaffold: App modules, IMU-only estimator/canceller, CLI |

Create tags after committing the matching tree:

```powershell
.\tools\tag_release.ps1
```
