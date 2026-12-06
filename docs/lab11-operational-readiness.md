# Laboratory 11 - Operational Readiness Checklist

Status values: PASS (verified with evidence), NOT IMPLEMENTED (optional capability that is not a Laboratory 11 requirement), UNVERIFIED (cannot be confirmed from evidence), PENDING (a person's decision still to come). No mandatory requirement is FAIL. Owner roles after the role
exchange: Driver Iris Claire D. Solano, Reviewer Kyla Chua (Kyla's lab review decision is pending).

| # | Item | Status | Evidence / note | Owner |
|---|---|---|---|---|
| 1 | Local deployment: clone, `composer install`, `npm ci`, `.env` from `.env.example`, `php artisan key:generate`, restore the dump, `php artisan config:clear`, `php artisan serve --port=8001`, `npm run build` | PASS | followed in the restore project | Driver |
| 2 | Verified Git revision | PASS | branch `lab11-backup-restore` from `51fff48`; final candidate SHA is in the pull request | Driver |
| 3 | Dependencies | PASS | Laravel 12.69.2, PHP 8.2.12, Composer 2.10.3, Node v24.11.1, npm 11.3.0 | Driver |
| 4 | Migration status | PASS | all 7 migrations "Ran" (batch 1) | Driver |
| 5 | Backup method and scope | PASS | `mysqldump --single-transaction --quick`; database only (no uploads exist) | Driver |
| 6 | Proposed schedule | PASS (proposal) | required deliverable: daily full backup proposed; implementing a scheduler is not a lab requirement | Driver |
| 7 | Proposed retention | PASS (proposal) | required deliverable: 7 daily copies proposed; not implemented | Driver |
| 8 | Protected backup storage | PASS | `C:\DevOpsBackups\Lab11`, outside Git | Driver |
| 9 | Access restrictions | PASS | inheritance removed; current user, SYSTEM, Administrators only | Driver |
| 10 | Restore procedure | PASS | executed into an empty separate database, exit 0 | Driver |
| 11 | Backup checksum | PASS | SHA-256 `b5a98997...785f` verified before restore | Driver |
| 12 | RPO / RTO targets | PASS | 24 h / 15 min agreed | Both |
| 13 | Measured recovery | PASS | original RTO 7 min 15 s, RPO 34 min 37 s; supplementary complete run 16 s, RPO 2 h 24 min 46 s | Driver |
| 14 | Authentication and authorization | PASS | student own-only, other student 404, student status update 403, admin allowed (repeated inside the timed supplementary run) | Driver |
| 15 | Monitoring and alerts | PASS | 20/20 checks on port 8001 via configurable script; alert path was tested in Lab 10 | Driver |
| 16 | Incident response runbook | PASS | Lab 10 runbook in `docs/` | Both |
| 17 | Assigned owners | PASS | recorded above | Both |
| 18 | Source database preservation | PASS | counts, checksums, records, `.env` unchanged (rechecked 12:24:39) | Driver |
| 19 | Restored application | PASS | live/ready 200, student and admin flows, 46 tests passed, build succeeded | Driver |
| 20 | Automated backup / alerting on backup failure | NOT IMPLEMENTED (optional) | no scheduled job or failure alert exists; not a mandatory Lab 11 requirement, kept as risk LAB11-002 | Driver |
| 21 | Backup encryption and off-machine copy | NOT IMPLEMENTED (optional) | backup lives on the same laptop; kept as risk LAB11-001 | Reviewer |
| 22 | Recovery notification to Iris (Lab 10, historical) | UNVERIFIED | no communication record is available; Iris's own confirmation is the only possible evidence | Kyla / Iris |
| 23 | Kyla lab review decision | PENDING | the student's own decision | Kyla |
| 24 | Iris GitHub pull request approval | PENDING | independent approval on GitHub | Iris |

## Unresolved risks and corrective actions
| ID | Risk | Action | Priority |
|---|---|---|---|
| LAB11-001 | Backup only on the same machine, not encrypted | Copy to protected second location; encrypt | High |
| LAB11-002 | Schedule and retention not implemented | Create scheduled daily backup, keep 7, test weekly restore | High |
| LAB11-003 | Dump made with the `root` account without a password (isolated lab) | Use dedicated backup/restore accounts with passwords | Medium |
| LAB11-004 | Database timestamps are UTC while reports use PHT | Note the offset in reports | Low |
| LAB11-005 | Monitor banner still says "LABORATORY 10" | Make the title configurable | Low |
| LAB10-004 | Monitor URL fixed | Done in this lab (`URL` environment variable, default unchanged) | Closed |

Count: 19 PASS (two are proposals, which is what the laboratory requires), 2 NOT IMPLEMENTED (optional), 1 UNVERIFIED
(historical Lab 10 notification), 2 PENDING (Kyla's and Iris's decisions), 0 mandatory FAIL. The earlier count was
17 PASS, 1 FAIL, 6 UNVERIFIED; the automated backup item was reclassified because the instructions ask for a
proposed schedule and retention, not an implemented scheduler. No result was changed to PASS without evidence.
