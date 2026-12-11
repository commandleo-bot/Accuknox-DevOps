
## Problem 2: Automation Scripts

This project includes two automation scripts developed using Bash and Python.

### 1. System Health Monitoring (Bash)

**File:** `scripts/system_health.sh`

Monitors the EC2 Linux system and reports:
- CPU utilization
- Memory utilization
- Disk utilization
- Resource status (OK or WARNING)

**Execution:**
```bash
chmod +x scripts/system_health.sh
./scripts/system_health.sh
```

A custom warning threshold can also be specified:

```bash
./scripts/system_health.sh 90
```

### 2. Application Health Checker (Python)

**File:** `scripts/app_health_check.py`

Checks web application availability using HTTP or HTTPS.

Features:
- HTTP response status code
- Application availability
- Response time measurement
- Connection error and timeout handling

**Execution:**
```bash
python3 scripts/app_health_check.py http://localhost:4499
```

**Validation:** Successfully tested against the Wisecow application running in Docker. Received HTTP 200 with application status HEALTHY.
