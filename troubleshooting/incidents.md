# Troubleshooting and Incident Management

## Incident 1 - HTTP 404 Not Found

Cause:
Requested resource did not exist.

Diagnostic tools:
- curl
- Apache access logs
- DocumentRoot inspection

Resolution:
Identify the missing resource and verify the requested path.

## Incident 2 - HTTP 502 Bad Gateway

Cause:
Backend service unavailable.

Diagnostic tools:
- systemctl status
- ss -tlnp
- Nginx error logs
- Direct backend HTTP requests

Resolution:
Identify the unavailable backend, restore the service
and verify HTTP connectivity.

## Incident 3 - HTTP 500 Internal Server Error

Cause:
JSP compilation errors.

Diagnostic tools:
- Tomcat logs
- journalctl
- Direct application requests

Resolution:
Correct JSP syntax and conflicting variable names.

## Incident 4 - JDBC Connection Failure

Error:
java.sql.SQLException: The url cannot be null

Cause:
Missing or incorrectly formatted JDBC URL property.

Diagnostic tools:
- Tomcat application logs
- MySQL client
- File permission checks
- JDBC configuration inspection

Resolution:
Correct the database configuration file and verify
application connectivity.

## Final Validation

- Apache endpoint: HTTP 200
- Tomcat endpoint: HTTP 200
- Database endpoint: HTTP 200
- HTTPS endpoint: HTTP 200
- Infrastructure health check: 0 errors
