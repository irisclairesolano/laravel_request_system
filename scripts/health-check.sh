
#!/usr/bin/env bash

URL="${URL:-http://127.0.0.1:8000/health/ready}"
SERVICE="Laravel Request System"
RESPONDER="${RESPONDER:-Assigned Lab10 Responder}"

CHECKS="${1:-20}"
INTERVAL=5
TIMEOUT=5
LATENCY_TARGET=0.500
ALERT_THRESHOLD=2

if ! [[ "$CHECKS" =~ ^[1-9][0-9]*$ ]]; then
    echo "Error: Number of checks must be a positive integer."
    exit 1
fi

success=0
failed=0
fast=0
consecutive_failures=0
alert_active=0

echo "========================================"
echo "LABORATORY 10 - READINESS MONITORING"
echo "========================================"
echo "Service: $SERVICE"
echo "Endpoint: $URL"
echo "Checks: $CHECKS"
echo "Interval: ${INTERVAL}s"
echo "Timeout: ${TIMEOUT}s"
echo "Responder: $RESPONDER"
echo "========================================"

for ((i=1; i<=CHECKS; i++)); do

    started_at=$(date +%s)
    timestamp=$(date '+%Y-%m-%dT%H:%M:%S%z')

    result=$(curl -s --max-time "$TIMEOUT" \
        -o /dev/null \
        -w "%{http_code} %{time_total}" \
        "$URL")

    curl_exit=$?

    read -r http_status response_time <<< "$result"

    if [[ "$curl_exit" -ne 0 ]]; then

        failed=$((failed + 1))
        consecutive_failures=$((consecutive_failures + 1))

        failure_type="Connection/transport failure (curl exit $curl_exit)"

        echo "[$timestamp] Check $i/$CHECKS | HTTP ${http_status:-000} | ${response_time:-N/A}s | $failure_type"

    elif [[ "$http_status" == "200" ]]; then

        success=$((success + 1))
        consecutive_failures=0

        if awk -v time="$response_time" \
            -v target="$LATENCY_TARGET" \
            'BEGIN {exit !(time <= target)}'; then

            fast=$((fast + 1))

        fi

        echo "[$timestamp] Check $i/$CHECKS | HTTP $http_status | ${response_time}s | SUCCESS"

        if [[ "$alert_active" -eq 1 ]]; then

            echo "RECOVERY: $timestamp | $SERVICE | Service ready | Responder: $RESPONDER"

            alert_active=0

        fi

    else

        failed=$((failed + 1))
        consecutive_failures=$((consecutive_failures + 1))

        failure_type="HTTP $http_status"

        echo "[$timestamp] Check $i/$CHECKS | HTTP $http_status | ${response_time}s | FAILED"

    fi

    if [[ "$consecutive_failures" -ge "$ALERT_THRESHOLD" && "$alert_active" -eq 0 ]]; then

        echo "----------------------------------------"
        echo "ALERT: $timestamp"
        echo "Service: $SERVICE"
        echo "Failure: $failure_type"
        echo "Consecutive failures: $consecutive_failures"
        echo "Responder: $RESPONDER"
        echo "----------------------------------------"

        alert_active=1

    fi

    if [[ "$i" -lt "$CHECKS" ]]; then

        elapsed=$(( $(date +%s) - started_at ))
        remaining=$((INTERVAL - elapsed))

        if [[ "$remaining" -gt 0 ]]; then
            sleep "$remaining"
        fi

    fi

done

availability=$(awk -v s="$success" -v t="$CHECKS" \
    'BEGIN {printf "%.2f", (s/t)*100}')

error_rate=$(awk -v f="$failed" -v t="$CHECKS" \
    'BEGIN {printf "%.2f", (f/t)*100}')

if [[ "$success" -gt 0 ]]; then

    latency_compliance=$(awk -v f="$fast" -v s="$success" \
        'BEGIN {printf "%.2f", (f/s)*100}')

else

    latency_compliance="N/A"

fi

echo ""
echo "========================================"
echo "MONITORING SUMMARY"
echo "========================================"
echo "Total checks: $CHECKS"
echo "Successful checks: $success"
echo "Failed checks: $failed"
echo "Successful checks within 500 ms: $fast"
echo "Availability: $availability%"
echo "Error rate: $error_rate%"

if [[ "$latency_compliance" == "N/A" ]]; then
    echo "Latency compliance: N/A"
else
    echo "Latency compliance: $latency_compliance%"
fi

if awk -v a="$availability" 'BEGIN {exit !(a >= 95)}'; then
    echo "Availability SLO: PASS"
else
    echo "Availability SLO: FAIL"
fi

if [[ "$latency_compliance" == "N/A" ]]; then

    echo "Latency SLO: UNVERIFIED"

elif awk -v l="$latency_compliance" 'BEGIN {exit !(l >= 95)}'; then

    echo "Latency SLO: PASS"

else

    echo "Latency SLO: FAIL"

fi

echo "========================================"
