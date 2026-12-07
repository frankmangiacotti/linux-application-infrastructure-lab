#!/bin/bash

echo "================================"
echo "INFRASTRUCTURE HEALTH CHECK"
echo "================================"
date

errors=0

echo ""
echo "SERVICE STATUS"

for service in nginx apache2 tomcat10 mysql
do
    if systemctl is-active --quiet "$service"
    then
        echo "[OK] $service is running"
    else
        echo "[ERROR] $service is not running"
        errors=$((errors + 1))
    fi
done

echo ""
echo "HTTP ENDPOINTS"

for path in / /app/ /app/database.jsp
do
    code=$(curl -s -o /dev/null -w "%{http_code}" \
        --max-time 10 "http://127.0.0.1$path")

    if [ "$code" = "200" ]
    then
        echo "[OK] $path - HTTP $code"
    else
        echo "[ERROR] $path - HTTP $code"
        errors=$((errors + 1))
    fi
done

echo ""
echo "MEMORY USAGE"
free -h

echo ""
echo "DISK USAGE"
df -h /

echo ""
echo "SYSTEM UPTIME"
uptime

echo ""
echo "================================"
echo "Total errors: $errors"

if [ "$errors" -eq 0 ]
then
    echo "Infrastructure: HEALTHY"
    exit 0
else
    echo "Infrastructure: DEGRADED"
    exit 1
fi
