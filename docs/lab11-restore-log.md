# Laboratory 11 - Restore Log

Times are PHT (UTC+8), 2026-12-06. Fictional data only. Restore project: branch `lab11-backup-restore`,
restored application on http://127.0.0.1:8001, restore database `lab11_restore` (the source database
`laravel_request_lab10` was never written to).

## Roles
| Phase | Driver | Reviewer |
|---|---|---|
| Before role exchange (backup) | Kyla Chua | Iris Claire D. Solano |
| After role exchange (restore, tests, release rehearsal) | Iris Claire D. Solano | Kyla Chua |

The exchange was confirmed by the partners in chat; it was recorded at 10:33:02. The exact time the
partners swapped is not known. All commands were executed by the automation on the driver's machine.

## Timeline
| Time | Step | Result |
|---|---|---|
| 09:58:38 - 09:58:39 | `mysqldump --single-transaction --quick` of the source database | exit 0, 11,563 bytes |
| 10:33:02 | Pre-restore checks: target differs from source, SHA-256 verified, 0 tables in target | OK |
| 10:33:15 | Simulated incident declared; RECOVERY_START | - |
| 10:33:15 - 10:33:16 | `mysql -u root lab11_restore < lab11_backup.sql` | exit 0, 10 tables, all InnoDB |
| 10:34 | Restored `.env` (DB_DATABASE, APP_URL, SESSION_COOKIE changed; APP_KEY kept private), `config:clear`, server on 8001 | connection to `lab11_restore` confirmed |
| 10:34:57 | `/health/live` and `/health/ready` | HTTP 200, readiness 0.18 s |
| 10:35 - 10:38 | Student login, own requests, `RESTORE-TEST-11` (ID 4) created and reopened, admin approved it | OK |
| 10:40:30 | RECOVERY_END after the final database check | 7 min 15 s |

## Integrity
| Check | Source | Restored | Result |
|---|---|---|---|
| users / requests / migrations rows | 3 / 3 / 7 | 3 / 3 / 7 (requests 4 after `RESTORE-TEST-11`) | PASS |
| CHECKSUM TABLE users / requests / migrations (at restore time) | 1431876714 / 1703590204 / 1252885410 | same | PASS |
| Requests 1-3 field by field | - | identical | PASS |

## Supplementary verification (after the timed recovery; not counted in the 7 min 15 s)
Performed at 10:52 - 11:03 and clearly separate from the timed exercise:
- Student 2 opened Student 1's request ID 4: **HTTP 404** (the application hides other students' records); the
  record was not in Student 2's list.
- Student 1 sent a real `PATCH /requests/4/status` (rejected): **HTTP 403**; status stayed `approved`.
- Student 2 sent the same request: **HTTP 404**; status stayed `approved`.
- Policy check inside the timed window: student NO, admin YES.
The timed measurement therefore covered student login, own-record access, administrator update, policy
checks, health checks and record creation/reopening, but not the cross-student HTTP and real unauthorized
PATCH tests; those were done afterwards.

## Source preservation (10:53:21)
`.env` of the source still shows `DB_DATABASE=laravel_request_lab10`, `APP_URL` port 8000 and its own session
cookie; the source app answers on 8000; requests 1-3 unchanged and approved; `RESTORE-TEST-11` count 0;
checksums equal the restore-time baseline.

## Supplementary complete timed recovery (second run, separate from the original exercise)
The original run (7 min 15 s) is unchanged. Because the cross-student and unauthorized PATCH checks happened
after that timer, a second complete run was done with the same verified backup (SHA-256 checked again) into a
new empty database `lab11_restore_timed`, served by a second instance of the restored application on port
8002. `laravel_request_lab10`, `lab11_restore` and the backup file were not changed. Preparation (checksum,
empty target, application instance) was finished before the timer. Service checks were run by one script that
uses HTTP requests (no manual browser steps).

| Time (PHT) | Step | Result |
|---|---|---|
| 12:23:24 | Simulated incident, timer start, restore command | exit 0 at 12:23:24 |
| 12:23:24+ | 10 tables; users / requests / migrations rows 3 / 3 / 7 and checksums equal to the source | PASS |
| | BACKUP-LAB-11 (ID 3): owner 1, quantity 1, status approved | PASS |
| | Student 1 login, own request ID 3 | HTTP 200 |
| | Student 2 opens ID 3 | HTTP 404 |
| | Student 2 / Student 1 `PATCH /requests/3/status` | HTTP 404 / HTTP 403; status stayed approved |
| | Administrator login; PATCH to pending, then back to approved | HTTP 302 twice; status changed and restored |
| | `/health/live`, `/health/ready` | HTTP 200 / 200 |
| | Student 1 creates RESTORE-TIMED-11B (ID 4) and reopens it | HTTP 302 / HTTP 200 |
| 12:23:40 | Timer stop after the last check | **16 s** |

Potential data-loss window for this run: 09:58:38 to 12:23:24 = 2 h 24 min 46 s (target 24 h, met).
This 16 s figure is a scripted run on a prepared environment and is not comparable with the manual 7 min 15 s;
both are reported. Output kept in `C:\DevOpsBackups\Lab11\timed_recovery_run2.txt` (outside Git).
Note: `/health/ready` only checks that the database accepts a connection, so it also answered 200 on the empty
target before the restore.

## Source preservation, final check (12:24:39)
The source `.env` still shows `DB_DATABASE=laravel_request_lab10` (last modified 08:51:41, before the backup
exercise); records 1-3 (MON-LAB-10, MON-RECOVERY-10, BACKUP-LAB-11) are approved and unchanged; checksums of
users / requests / migrations equal the restore-time baseline (1431876714 / 1703590204 / 1252885410); no
`RESTORE-%` records exist in the source; port 8000 answers live and ready with HTTP 200.
