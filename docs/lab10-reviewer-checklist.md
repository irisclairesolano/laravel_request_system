# Laboratory 10 - Reviewer Checklist for Iris

Branch `lab10-monitoring`, commit to be reviewed: see the pull request. Tick each item only
after checking it yourself. Do not approve if an item fails.

## Implementation
- [ ] `ServiceRequestController.php` logs `request.created` and `request.status_updated`
      with timestamp, request_id, record_id and outcome only (no description, password or token).
- [ ] `routes/web.php` has `/health/live` (always 200) and `/health/ready` (200 or 503, no error details).
- [ ] `config/database.php` sets the connection timeout from `DB_CONNECT_TIMEOUT`.
- [ ] `scripts/health-check.sh` checks every 5 s with a 5 s timeout, alerts after 2 consecutive failures,
      suppresses duplicate alerts inside one run (limitation: LAB10-002).

## Monitoring evidence
- [ ] 20 baseline checks: 20/20 HTTP 200, availability 100%, error rate 0%, latency compliance 100%.
- [ ] SLOs: availability >= 95%, latency within 500 ms for >= 95% of successes.

## Incident response (check what is genuinely confirmed)
- [ ] Runbook names the partners and responsibilities.
- [ ] Role exchange actually happened: Kyla as driver, Iris as reviewer (confirm yourself). The original incident was NOT run under the exchanged roles.
- [ ] Outage evidence: port 3399, liveness 200, readiness timeout, alert at 20:14:15 on 2026-12-05.
- [ ] You received the incident and recovery notifications (confirm yourself).
- [ ] Containment (no test writes during the outage) was actually done (confirm yourself).
- [ ] Additional exercise 2026-12-06 (section 10 of the review): 503 in 2.3 s, one alert at 08:42:17, recovery 08:51:41, two post-recovery checks 200, 46 tests passed.`n- [ ] Recovery (original): port 3306, live and ready 200 at 20:17:24; two post-recovery checks both HTTP 200.

## Recovery and tests
- [ ] Smoke tests S-01 to S-09 in `docs/lab10-smoke-test-results.md`.
- [ ] MON-LAB-10 (ID 1) preserved; MON-RECOVERY-10 (ID 2) exists once.
- [ ] Regression: 46 passed, 189 assertions (SQLite in memory).

## Git
- [ ] Only nonsecret Laboratory 10 files changed (8 files); no `.env`, keys, dumps or recordings.
- [ ] Backlog LAB10-001 to LAB10-005 are reasonable.

## Steps in GitHub
1. Open the pull request (base `main`, compare `lab10-monitoring`) from your own account.
2. Open the Files changed tab and review the items above.
3. Choose Review changes, then Approve or Request changes, and submit.
4. Tell Kyla the date and the commit SHA you approved.


