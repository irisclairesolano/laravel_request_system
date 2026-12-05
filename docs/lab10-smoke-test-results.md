# Laboratory 10 - Post-Recovery Smoke Test Results

Executed 2026-12-05, 22:29-22:30 PHT, on `http://127.0.0.1:8000` with fictional accounts,
using automated Microsoft Edge. These are **later verification** results.

| ID | Scenario | Expected | Actual | Result | Evidence |
|---|---|---|---|---|---|
| S-01 | `/health/live` | HTTP 200 | HTTP 200 | PASS | F-01 |
| S-02 | `/health/ready`, database and port | HTTP 200, `laravel_request_lab10`, port 3306 | HTTP 200, `laravel_request_lab10`, 3306 | PASS | F-02 |
| S-03 | Student login, dashboard, requests page | Pages open | Dashboard and requests page opened | PASS | 10-24a, 10-24b |
| S-04 | Create MON-RECOVERY-10 (qty 1) | Created, owned by student, pending | ID 2, owner student1@example.com, pending | PASS | 10-25a, 10-25 |
| S-05 | Reopen from list | Same details | Details and owner match | PASS | 10-26a, 10-26 |
| S-06 | Admin status update to approved | DB shows approved; log entry | DB status approved; log `request.status_updated` record_id 2 at 2026-12-05T14:30:07+00:00 | PASS | 10-27a, 10-27b, 10-27 |
| S-07 | Student sees no admin control | No status form | 0 status selects on the student page | PASS | 10-28 |
| S-08 | Backend rejects student update, DB unchanged | 403, row unchanged | Automated tests `only administrators can update status`, `t04 student status patch is denied` pass | PASS | regression_test_output.txt, 10-06 |
| S-09 | Original MON-LAB-10 preserved | ID 1, approved | ID 1, owner student1@example.com, approved | PASS | 10-29 |

Records: MON-LAB-10 = ID 1, Student 1, approved. MON-RECOVERY-10 = ID 2, Student 1, approved
(after the admin update; pending at creation).

Note: the first admin click in the script hit a label and did not change the status
(no log entry); the update was repeated once and succeeded.
