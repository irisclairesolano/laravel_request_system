# Laboratory 11 - Recovery Measurements

| Measure | Value |
|---|---|
| Backup recovery point (snapshot start) | 2026-12-06 09:58:38 |
| Simulated incident | 2026-12-06 10:33:15 |
| Recovery start (immediately before the restore command) | 10:33:15 |
| Restore command finished | 10:33:16 (exit 0) |
| Recovery end (after the last verification) | 10:40:30 |
| **Recovery interval (RTO measured)** | **7 min 15 s** |
| RTO target | 15 min - **met** (7 min 45 s margin) |
| **Potential data-loss window (RPO measured)** | **34 min 37 s** (10:33:15 - 09:58:38) |
| RPO target | 24 h - **met** |

Notes
- The interval includes manual browser steps (login, create, approve), so it is a realistic end-to-end figure,
  not only the restore command (about 1 s).
- Role exchange (10:33:02) happened before the timer; no waiting time is inside the interval.
- Measurements are from a single local run with a very small database; they do not predict larger data.
- The cross-student HTTP and real unauthorized-update tests ran after the timer (see restore log).

## Release rehearsal measurements (restored application, port 8001)
| Check | Result |
|---|---|
| 20 readiness checks, 11:00:41 - 11:02:19 | 20/20 HTTP 200; min 0.214 s, max 0.459 s (first request), mean about 0.261 s |
| Availability / error rate / latency compliance (<= 500 ms) | 100.00% / 0.00% / 100.00%; both SLOs PASS |
| Smoke tests, 11:03:25 | live 0.29 s, ready 0.23 s, login page 0.27 s, login POST 0.72 s (302), request list 0.43 s, request detail 0.24 - 0.28 s |

Possible bottleneck: the login POST (0.72 s) and the request list (0.43 s) are the slowest, close to the
500 ms target. Password hashing (bcrypt) is deliberately slow, and the list performs a database query plus
rendering with the PHP built-in development server (single process). A cold first request was also the slowest
readiness check (0.459 s). With more data, an index on `requests.user_id` and pagination (already used) matter.

## Supplementary complete timed recovery (12:23:24 - 12:23:40)
| Measure | Value |
|---|---|
| Target database | new empty `lab11_restore_timed`, application instance on port 8002 |
| Timer | started immediately before the restore command, stopped after all required checks |
| **Recovery interval** | **16 s** (scripted HTTP checks, prepared environment) |
| Potential data-loss window | 2 h 24 min 46 s (09:58:38 to 12:23:24) |
| Targets | RTO 15 min met; RPO 24 h met |
The original 7 min 15 s measurement is kept as the official manual end-to-end figure. The second run includes
the cross-student request, the real unauthorized PATCH requests and the unchanged-record check inside the timer.
