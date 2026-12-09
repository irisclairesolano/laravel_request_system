# Laboratory 11 - Technical Review Summary

Assistant-supported technical review prepared from actual command results. It is not Kyla's personal reviewer decision and not Iris's GitHub approval.

| Area | Result |
|---|---|
| Backup | PASS - exit 0, 11,563 bytes, SHA-256 verified, outside Git, ACL restricted |
| Restore | PASS - exit 0 into empty `lab11_restore`, 10 InnoDB tables |
| Database integrity | PASS - counts and checksums equal; 3 original records identical |
| RPO / RTO | PASS - 34 min 37 s (24 h target) / 7 min 15 s (15 min target) |
| Access control | PASS - 404 for other student's record, 403 for student status update, record unchanged, admin allowed |
| Source preservation | PASS - no change in records, checksums, `.env`; port 8000 alive |
| Regression tests | PASS - 46 passed, 189 assertions, 0 failures, 0 skipped (SQLite `:memory:`) |
| Frontend build | PASS - `vite build`, 59 modules, built in 3.52 s |
| Monitoring | PASS - 20/20 HTTP 200 on 8001, 100% availability, 0% errors, 100% latency compliance |
| Security | PASS - no key, password, dump or `.env` in the repo changes |
| Supplementary timed recovery | PASS - 12:23:24 to 12:23:40 (16 s), all required checks including cross-student, unauthorized PATCH and record unchanged, new empty `lab11_restore_timed` |
| Readiness checklist | 19 PASS, 2 NOT IMPLEMENTED (optional), 1 UNVERIFIED (historical), 2 PENDING (human decisions), 0 mandatory FAIL |

Findings and limits
1. The original 7 min 15 s timer ended before the cross-student HTTP and real unauthorized PATCH tests. Those tests
   were then repeated inside a second complete timed run (16 s) on a new empty database; both results are kept.
2. A real unauthorized request by Student 2 returns 404 instead of 403 because other students' records are
   hidden; this is intended behaviour.
3. Several keystroke batches landed in other windows (browser) during automation; they were repeated in the
   correct terminal and no repository or database data was affected.
4. Backup schedule, retention, encryption and an off-machine copy are proposals or optional improvements, not implemented.
5. `/health/ready` checks only that the database accepts a connection; it answers 200 on an empty database.

Recommended decision: **Proceed** to Kyla's lab review and then Iris's GitHub review, with corrective actions
LAB11-001 to LAB11-005 tracked in `docs/lab11-operational-readiness.md`.
