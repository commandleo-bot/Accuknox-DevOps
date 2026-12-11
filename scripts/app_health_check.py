#!/usr/bin/env python3

import sys
import time
import urllib.request
import urllib.error
from urllib.parse import urlparse


def check_application(url):
    parsed = urlparse(url)

    if parsed.scheme not in ("http", "https") or not parsed.netloc:
        print("ERROR: Please provide a valid HTTP or HTTPS URL.")
        return 1

    print("=" * 50)
    print("       APPLICATION HEALTH CHECKER")
    print("=" * 50)
    print(f"Application URL: {url}")

    start_time = time.time()

    try:
        request = urllib.request.Request(
            url,
            headers={"User-Agent": "ApplicationHealthChecker/1.0"}
        )

        with urllib.request.urlopen(request, timeout=10) as response:
            status_code = response.status

        elapsed = time.time() - start_time

        print(f"HTTP Status Code: {status_code}")
        print(f"Response Time: {elapsed:.2f} seconds")

        if 200 <= status_code < 400:
            print("Application Status: HEALTHY")
            return 0

        print("Application Status: UNHEALTHY")
        return 1

    except urllib.error.HTTPError as error:
        print(f"HTTP Status Code: {error.code}")
        print("Application Status: UNHEALTHY")
        return 1

    except (urllib.error.URLError, TimeoutError, OSError) as error:
        print(f"Connection Error: {error}")
        print("Application Status: UNREACHABLE")
        return 1


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Usage: python3 scripts/app_health_check.py <URL>")
        sys.exit(1)

    sys.exit(check_application(sys.argv[1]))

cat > scripts/app_health_check.py <<'PYTHON'
#!/usr/bin/env python3

import sys
import time
import urllib.request
import urllib.error
from urllib.parse import urlparse


def check_application(url):
    parsed = urlparse(url)

    if parsed.scheme not in ("http", "https") or not parsed.netloc:
        print("ERROR: Please provide a valid HTTP or HTTPS URL.")
        return 1

    print("=" * 50)
    print("       APPLICATION HEALTH CHECKER")
    print("=" * 50)
    print(f"Application URL: {url}")

    start_time = time.time()

    try:
        request = urllib.request.Request(
            url,
            headers={"User-Agent": "ApplicationHealthChecker/1.0"}
        )

        with urllib.request.urlopen(request, timeout=10) as response:
            status_code = response.status

        elapsed = time.time() - start_time

        print(f"HTTP Status Code: {status_code}")
        print(f"Response Time: {elapsed:.2f} seconds")

        if 200 <= status_code < 400:
            print("Application Status: HEALTHY")
            return 0

        print("Application Status: UNHEALTHY")
        return 1

    except urllib.error.HTTPError as error:
        print(f"HTTP Status Code: {error.code}")
        print("Application Status: UNHEALTHY")
        return 1

    except (urllib.error.URLError, TimeoutError, OSError) as error:
        print(f"Connection Error: {error}")
        print("Application Status: UNREACHABLE")
        return 1


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Usage: python3 scripts/app_health_check.py <URL>")
        sys.exit(1)

    sys.exit(check_application(sys.argv[1]))
