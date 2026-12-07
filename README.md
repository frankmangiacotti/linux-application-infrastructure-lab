# Linux Application Infrastructure Lab

## Project Overview

A hands-on Linux system administration project focused on
application infrastructure, service configuration, database
integration, security, automation and troubleshooting.

The environment was deployed on Ubuntu 24.04 LTS using WSL2.

## Technologies

- Linux / Ubuntu Server environment
- Nginx Reverse Proxy
- Apache HTTP Server
- Apache Tomcat 10
- Java 17 and JSP
- MySQL 8
- SQL and JDBC
- SSL/TLS and OpenSSL
- Bash Scripting
- Systemd and Cron
- Git and GitHub

## Infrastructure Architecture

```text
              Client / Browser
                     |
              HTTP / HTTPS
                80 / 443
                     |
              Nginx Reverse Proxy
                /           \
               /             \
       Apache :8080       Tomcat :8081
       Static Content     Java Application
                                |
                               JDBC
                                |
                           MySQL :3306
```

## Implemented Features

### Linux System Administration

- Service and process management
- Package installation and configuration
- File permissions and ownership
- Network port inspection
- System resource monitoring
- Log analysis and troubleshooting

### Web Infrastructure

- Apache Virtual Host configuration
- Nginx reverse proxy configuration
- Path-based routing
- Backend service isolation
- HTTP endpoint validation

### Application Server

- Apache Tomcat installation and configuration
- Java application deployment
- Dynamic JSP pages
- Application log analysis
- JDBC driver integration

### Database Administration

- MySQL installation and configuration
- Database and table creation
- SQL queries and CRUD operations
- Primary and foreign keys
- INNER JOIN and LEFT JOIN
- Database user management
- Least privilege access
- Database export using mysqldump

### Security

- Self-signed TLS certificate generation
- HTTPS configuration
- TLS termination on Nginx
- Private key permission management
- Certificate validation
- Separation of application credentials
- Local backend network binding

### Automation and Monitoring

- Bash health-check script
- Systemd service availability checks
- HTTP endpoint monitoring
- Memory and disk usage inspection
- Exit code management
- Log output and scheduled execution configuration

## Troubleshooting

The project includes controlled failure scenarios
and actual configuration issues encountered during deployment.

| Incident | Diagnostic approach |
|---|---|
| HTTP 404 | Resource and Apache log inspection |
| HTTP 502 | Reverse proxy and backend connectivity |
| HTTP 500 | Tomcat logs and JSP compilation |
| JDBC failure | Database connection configuration |
| Service failure | Systemd, ports and HTTP validation |

Detailed incident documentation is available in
[troubleshooting/incidents.md](troubleshooting/incidents.md).

## Repository Structure

```text
apache/           Apache configuration and HTML
nginx/            Reverse proxy and TLS configuration
tomcat/           Java application and configuration
mysql/            Database structure and sample data
scripts/          Bash monitoring automation
troubleshooting/  Incident documentation
evidence/         Infrastructure validation results
```

## Validation Results

| Component | Result |
|---|---|
| Apache HTTP endpoint | HTTP 200 |
| Tomcat application | HTTP 200 |
| MySQL integration | Successful |
| HTTPS certificate validation | HTTP 200 |
| Infrastructure health check | 0 errors |

Validation evidence:

- [Infrastructure Health Check](evidence/health-check.txt)
- [HTTPS Validation](evidence/https-validation.txt)

## Run the Health Check

On the configured Linux environment:

```bash
bash scripts/health-check.sh
```

## Security and Scope

This project is a local educational lab, not a
production-ready deployment.

Passwords, private keys, session cookies and runtime
logs are excluded from the public repository.

The database configuration example contains placeholder
credentials. The MySQL JDBC driver and TLS certificates
must be provisioned separately.

## Skills Demonstrated

Linux System Administration, Application Support,
Infrastructure Management, Troubleshooting, Apache,
Nginx, Tomcat, MySQL, SQL, JDBC, SSL/TLS, Bash,
Systemd, Monitoring, Automation and Git.

## Author

**Francesco Pio Mangiacotti**

- LPIC-1 Certified
- Microsoft Certified: Azure Administrator Associate (AZ-104)
- Focus: Linux System Administration, Cloud and IT Infrastructure
