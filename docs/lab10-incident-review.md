# Laboratory 10 - Blameless Incident Review

Status: DRAFT for partner review. Times are PHT (UTC+8) on December 5, 2026. Entries marked
**UNVERIFIED** have no recoverable evidence and must be completed by the partners from their
own records. Nothing here was invented.

## 1. Summary

| Item | Value |
|---|---|
| Incident title | Controlled local database connection outage (DB_PORT changed to unused port 3399) |
| Affected service | Laravel Request System, readiness endpoint `/health/ready` |
| Environment | Private local lab, `http://127.0.0.1:8000`, database `laravel_request_lab10` |
| Branch / starting revision | `lab10-monitoring` / `886c47ab4e6f6202604f6b4d1804ac80319924d3` |
| Incident start | Between 17:17:22 and 20:12:47 (exact time of the `.env` edit not recorded) |
| Detection | 20:12:47 (readiness check timed out); checker run started 20:14:10 |
| Alert generated | 2026-12-05T20:14:15+0800 (after 2 consecutive failures) |
| Recovery verified | 2026-12-05 20:17:24 (liveness 200, readiness 200, `DB_PORT=3306`) |

## 2. Verified preparation

| Time | Event | Evidence |
|---|---|---|
| 17:15:45 - 17:17:22 | Official baseline: 20 readiness checks, 20 HTTP 200, availability 100%, error rate 0%, latency compliance 100% | Evidence 10-12, 10-12c, 10-13 |
| about 17:27 | `Test-NetConnection 127.0.0.1 -Port 3399` returned `TcpTestSucceeded : False` (port unused) | Evidence 10-14 |

## 3. Incident timeline (controlled outage)

| Step | Time | Observed result |
|---|---|---|
| `.env` DB_PORT changed 3306 to 3399; server reported "Environment modified. Restarting server..." | after 17:17:22, before 20:12:47 | `.env:26:DB_PORT=3399` |
| `php artisan config:clear` and tinker check | before 20:12:47 | "Configuration cache cleared successfully."; `config('database.connections.mysql.port')` = "3399" |
| Liveness / readiness during outage | 20:12:47 onward | liveness `{"status":"alive"}` HTTP 200; readiness curl timed out after 5011 ms, HTTP status 000 (a timeout, not a 503 response) |
| Monitoring run, 2 checks | 20:14:10, 20:14:15 | HTTP 000 on both (curl exit 28); ALERT at 20:14:15 with "Consecutive failures: 2"; availability 0.00%, error rate 100.00%, availability SLO FAIL |
| Containment (suspend writes) | UNVERIFIED | not confirmed by the student |
| Partner notification | During the incident, 2026-12-05 | Chat message to Iris, reported by Kyla Chua. Exact time and message text not recorded; no screenshot; Iris's own confirmation is pending |
| `.env` restored: `DB_PORT=3306`, `php artisan config:clear` | between 20:14:15 and 20:17:04 | `.env:26:DB_PORT=3306` |
| Post-recovery monitoring run, 2 checks | 20:17:04, 20:17:09 | HTTP 200 both; availability 100%; latency compliance 50% (second check 0.79 s), latency SLO FAIL |
| Recovery verification | 20:17:24 | liveness 200, readiness 200 |

The 20-check post-recovery run (Step 16) is UNVERIFIED; only the two-check run above was found.

## 4. Impact

Readiness did not answer within 5 s while the port was wrong, so database-backed functions
were unavailable while liveness stayed HTTP 200. No real users or shared services were
involved (isolated local lab).

## 5. Root cause and contributing factors

- Cause (by design of the exercise): the local `.env` database port was pointed at an unused
  port, so the MySQL connection could not be opened.
- Contributing factors: configuration is cached, so `php artisan config:clear` is required
  after each `.env` change; alert suppression exists only inside one checker run; the
  runbook still contains placeholder partner names; incident evidence was not saved to a file
  at the time (LAB10-001).
- Readiness timeout (investigated 2026-12-06): the readiness route already caught the database
  error and returned a generic 503. Measured on a separate temporary server with port 3399, the
  original route answered 503 after 8.4 s. A single connection attempt takes about 2 s on Windows
  because a refused connection is slow, and Laravel retries refused connections twice (connector and
  query level), so about 4 attempts = 8 s, longer than the 5 s checker limit. That is why the checker saw a timeout.
  Fix: the readiness route now makes one direct PDO attempt for MySQL. In the same test it returned 503
  after 2.4 s, and 200 after 0.36 s with port 3306. The original incident results are unchanged.

## 6. Later verification

Post-recovery smoke tests ran 22:29-22:30 PHT with fictional accounts. This is a later
verification, not the original recovery run: live 200, ready 200, MON-RECOVERY-10 created
(ID 2) and approved, student has no status control, MON-LAB-10 (ID 1) preserved. Regression
on SQLite `:memory:`: 46 passed (189 assertions). Details: `docs/lab10-smoke-test-results.md`.

## 7. Lessons learned

- Separate liveness from readiness so a database fault is visible while the process is alive.
- Clear the configuration cache after every `.env` change.
- Record alert output and timestamps at the time of the incident.

## 8. Corrective and preventive actions

See `docs/lab10-backlog.md` (LAB10-001 to LAB10-005).

## 9. Reviewer verification

Assigned reviewer: Iris Claire D. Solano (repository owner `irisclairesolano`).
Reviewer approval: PENDING (no genuine approval yet).
Role exchange: corrected assignment is Driver Kyla Chua, Reviewer Iris. Not yet confirmed by both partners; the original incident was not run under the exchanged roles.
Reviewed commit SHA: pending approval.



## 10. Additional controlled incident exercise (2026-12-06) - separate from the original incident

Roles confirmed by Kyla Chua and Iris on 2026-12-06 (exact time not recorded): Driver Kyla Chua,
Reviewer Iris Claire D. Solano, Incident Responder Kyla Chua, Communication and Evidence Owner Iris.
These roles apply to this exercise only, not to the original incident of 2026-12-05.

| Time (PHT, 2026-12-06) | Event | Result |
|---|---|---|
| 08:40:59 | Pre-checks | branch lab10-monitoring, HEAD 95c1ac8, DB_PORT=3306, database laravel_request_lab10, port 3399 unused (TcpTestSucceeded False), MON-LAB-10 and MON-RECOVERY-10 present, live 200, ready 200 |
| 08:41:41 | Containment started (Kyla confirmed: no test creates or admin status updates). DB_PORT changed 3306 to 3399 | `.env` shows DB_PORT=3399 |
| 08:41:42 | `php artisan config:clear` | cache cleared |
| 08:41:56 | Detection: liveness 200 (0.36 s); readiness 503 `not_ready` in 2.30 s | readiness correction verified (within the 5 s monitor timeout) |
| 08:42:12 - 08:42:23 | Monitoring run, 3 checks | all HTTP 503 (about 2.28 s each); ONE alert at 08:42:17 after 2 failures; check 3 raised no second alert (suppression works inside one run); availability 0%, error rate 100% |
| after 08:42:23, before 08:51:41 | Partner notification by chat message to Iris | Sent and acknowledged according to Kyla; exact times not recorded; no screenshot |
| 08:51:41 | DB_PORT restored to 3306 and `config:clear` | `.env` shows DB_PORT=3306 |
| 08:51:56 | Recovery checks | live 200 (0.35 s), ready 200 (0.22 s) |
| 08:52:03, 08:52:08 | Two-check monitoring | both HTTP 200 (0.281 s, 0.317 s); availability 100%, error rate 0%, latency compliance 100%, both SLOs PASS |
| 08:52:29 | Records verified; writes may resume | MON-LAB-10 (ID 1) and MON-RECOVERY-10 (ID 2) present and approved, no duplicates |
| after recovery | Regression tests (SQLite in memory) | 46 passed, 189 assertions |

Not yet done: recovery notification to Iris (to be sent by Kyla); Iris's own confirmation of the
notification, the roles and the containment; pull request review.
The original-incident limits are unchanged (edit time after 17:17:22 and before 20:12:47; restore
between 20:14:15 and 20:17:04; readiness timed out then).
