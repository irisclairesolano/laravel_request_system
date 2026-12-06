# Laboratory 10 - Corrective Action Backlog

Local backlog (no external GitHub issue or project board was created). Owners are
placeholders until the partners confirm them.

| ID | Problem | Action | Owner | Priority | Acceptance criteria | Status |
|---|---|---|---|---|---|---|
| LAB10-001 | Incident evidence (alert output, timestamps, partner message) was not captured during the outage | Add a step to the runbook to save the checker output and timestamps to a sanitized log file during every incident | Driver (name TBD) | High | Runbook has the step; a test run produces a saved sanitized output file | Open |
| LAB10-002 | Duplicate-alert suppression works only inside one script run | Store alert state in a small local state file so suppression continues across runs until recovery | Driver (name TBD) | Medium | Two separate runs during one outage show one ALERT; a RECOVERY line clears the state | Open |
| LAB10-003 | Runbook had placeholder partner names and responder | Fill in real names and responder | Both partners | High | No `[Partner ...]` text remains | Done: names filled in (role exchange confirmed 2026-12-06) |
| LAB10-004 | Monitor URL and port are hard-coded in `scripts/health-check.sh` | Allow `URL` to be set by environment variable with the current value as default | Reviewer (name TBD) | Low | Script runs against another port without editing the file | Open |
| LAB10-005 | During the outage readiness timed out (curl 5 s, HTTP 000) instead of returning a quick 503 | Investigate `DB_CONNECT_TIMEOUT` versus the checker 5 s limit so readiness returns 503 promptly | Driver (name TBD) | Medium | With port 3399, `/health/ready` returns 503 within 5 s | Cause found (Windows refused-connection delay x Laravel retries = 8.4 s). Fix in `routes/web.php`: 503 in 2.4 s on a temporary test server. Verified in the 2026-12-06 exercise: 503 in 2.30 s. Closed |



