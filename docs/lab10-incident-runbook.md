
# Laboratory 10 - Incident Response Runbook

## 1. Service Information

- Service Name: Laravel Request System
- Environment: Private Local Laboratory Environment
- Laravel Version: 12.69.2
- PHP Version: 8.2.12
- Branch: lab10-monitoring
- Application URL: http://127.0.0.1:8000
- Database: laravel_request_lab10
- Database Host: 127.0.0.1
- Normal Database Port: 3306
- Liveness Endpoint: /health/live
- Readiness Endpoint: /health/ready

## 2. Assigned Responsibilities

Before Incident Simulation (original arrangement; Kyla/Iris order to be confirmed by the partners):
- Driver: Iris Claire D. Solano
- Reviewer: Kyla Chua

After Role Exchange (CORRECTED assignment; the exchange is NOT yet confirmed or performed):
- Driver: Kyla Chua
- Reviewer: Iris Claire D. Solano (also the final GitHub reviewer)
- Incident Responder: Kyla Chua (driver)
- Communication and Evidence Owner: Iris Claire D. Solano (reviewer)

Role activities after the exchange:
- Driver (Kyla): record the current DB_PORT and time, change DB_PORT 3306 to 3399,
  run `php artisan config:clear`, run the monitoring script, restore DB_PORT 3306,
  clear the cache again and verify recovery.
- Reviewer (Iris): confirm port 3399 is unused and the starting records exist, keep
  the time log, check each result against the expected output, confirm no test writes
  happen during the incident, review the screenshots and verify the restore.
- Both: send and acknowledge the incident and recovery notifications.
Do not record the exchange as done until both partners confirm it.
The final GitHub reviewer remains Iris.

The partners must exchange responsibilities before
performing the incident simulation.

## 3. Monitoring Configuration

- Number of Baseline Checks: 20
- Monitoring Interval: 5 seconds
- HTTP Request Timeout: 5 seconds
- Database Connection Timeout: 3 seconds
- Alert Threshold: 2 consecutive readiness failures
- Availability SLO: At least 95%
- Latency SLO: At least 95% of successful requests
  must complete within 500 milliseconds.
- Alert Suppression: Repeated alerts are suppressed
  until recovery within the same monitoring run.

## 4. Baseline Monitoring Results

Date: December 5, 2026

- First Check: 5:15:45 PM (PHT)
- Last Check: 5:17:22 PM (PHT)
- Total Checks: 20
- Successful Checks: 20
- Failed Checks: 0
- Successful Checks Within 500 ms: 20
- Availability: 100%
- Error Rate: 0%
- Latency Compliance: 100%
- Fastest Response: 176.508 ms
- Slowest Response: 247.065 ms
- Availability SLO: PASS
- Latency SLO: PASS

The baseline monitoring results confirm that the
application was operational before the controlled
incident simulation.

## 5. Detection

Owner: Incident Responder

1. Execute the readiness monitoring script.
2. Observe HTTP status codes and response times.
3. Detect two consecutive readiness failures.
4. Verify that an automatic alert is generated.
5. Record the alert timestamp, service name,
   failure type, and assigned responder.
6. Preserve the monitoring output as evidence.

## 6. Triage

Owner: Driver

1. Verify that the Laravel server is running.
2. Check the liveness endpoint.
3. Check the readiness endpoint.
4. Inspect the local database connection settings.
5. Identify whether the problem affects the
   application or its database connection.
6. Record the verified cause of the incident.

Expected results during the simulated database outage:

- Liveness: HTTP 200
- Readiness: HTTP 503

Do not expose database passwords, application keys,
or sensitive configuration values.

## 7. Containment

Owner: Driver

1. Temporarily suspend request creation and
   administrator status updates.
2. Notify the assigned partner about the incident.
3. Limit the incident to the isolated Lab10 project.
4. Preserve all existing database records.
5. Preserve monitoring output and relevant evidence.
6. Do not modify the original Laravel project.
7. Do not stop the shared MySQL service.
8. Do not reset, reseed, or delete the database.

## 8. Recovery

Owner: Incident Responder

1. Restore the original database port to 3306.
2. Clear the Laravel configuration cache using:

   php artisan config:clear

3. Restart the Laravel application using:

   php artisan serve --host=127.0.0.1 --port=8000

4. Verify that the liveness endpoint returns HTTP 200.
5. Verify that the readiness endpoint returns HTTP 200.
6. Repeat the readiness monitoring checks.
7. Record the actual recovery completion timestamp.

## 9. Recovery Smoke Testing

Owner: Reviewer

1. Verify successful student login.
2. Create a fictional request named MON-RECOVERY-10.
3. Reopen the newly created request.
4. Verify successful administrator login.
5. Update the status of MON-RECOVERY-10 as administrator.
6. Verify that students cannot perform administrator-only
   status updates.
7. Confirm that the original MON-LAB-10 request
   remains available with its approved status.
8. Record all actual smoke-test results.

## 10. Communication

Owner: Communication and Evidence Owner

1. Notify the partner when an incident is detected.
2. Report the affected service and functionality.
3. Communicate containment and recovery actions.
4. Notify the partner when service is restored.
5. Record the actual timestamps of all communications.

## 11. Evidence Preservation

Owner: Reviewer

Preserve the following evidence:

- Healthy baseline monitoring results
- Original database port configuration
- Temporary database port configuration
- Liveness response during the incident
- Readiness response during the incident
- Automatic consecutive failure alert
- Incident notification to the partner
- Database configuration restoration
- Successful post-recovery health checks
- Recovery smoke-test results
- Original MON-LAB-10 record verification

Do not include passwords, application keys, authentication
tokens, or complete environment files in screenshots,
documentation, or Git commits.

## 12. Post-Incident Review

Owner: Both Partners

After completing the incident simulation, prepare a
blameless incident review containing:

- Actual incident timeline
- Service impact
- Verified root cause
- Contributing factors
- Containment actions
- Recovery actions
- Recovery verification results
- Corrective and preventive actions
- Assigned action owners
- Corrective action backlog item
- Partner review and approval

The purpose of the review is to improve system reliability
and incident response procedures without blaming
individual team members.


## 13. Exercise log
The additional controlled exercise of 2026-12-06 (driver Kyla Chua, reviewer Iris) is recorded in docs/lab10-incident-review.md section 10.

