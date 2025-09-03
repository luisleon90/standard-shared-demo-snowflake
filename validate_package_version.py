import yaml
import sys
from pathlib import Path

PACKAGES_YML = Path(__file__).parent / "packages.yml"
EXPECTED_PACKAGE = "calogica/dbt_expectations"
EXPECTED_VERSION = "0.8.4"

def validate_package_version():
    try:
        with open(PACKAGES_YML, "r") as f:
            data = yaml.safe_load(f)
    except Exception as e:
        print(f"Error reading {PACKAGES_YML}: {e}")
        sys.exit(1)

    packages = data.get("packages", [])
    for pkg in packages:
        if pkg.get("package") == EXPECTED_PACKAGE:
            if str(pkg.get("version")) == EXPECTED_VERSION:
                print(f"PASS: {EXPECTED_PACKAGE} version is {EXPECTED_VERSION}")
                return True
            else:
                print(f"FAIL: {EXPECTED_PACKAGE} version is {pkg.get('version')}, expected {EXPECTED_VERSION}")
                return False
    print(f"FAIL: {EXPECTED_PACKAGE} not found in packages.yml")
    return False

if __name__ == "__main__":
    valid = validate_package_version()
    sys.exit(0 if valid else 1)
