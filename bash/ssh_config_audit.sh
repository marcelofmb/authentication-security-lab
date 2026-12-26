#!/bin/bash
set -u

echo "=================================="
echo "       SSH SECURITY AUDIT"
echo "=================================="

# Check whether SSH server is installed
if ! command -v sshd >/dev/null 2>&1; then
    echo "[ERROR] SSH server (sshd) is not installed."
    exit 1
fi

# Read effective SSH configuration
if ! CONFIG=$(sudo sshd -T 2>/dev/null); then
    echo "[ERROR] Failed to read effective SSH configuration via 'sudo sshd -T'."
    exit 1
fi

check_setting() {
    local KEY="$1"
    local EXPECTED="$2"
    local VALUE

    VALUE=$(printf '%s\n' "$CONFIG" | grep -i "^${KEY} " | head -n 1)

    if [ -z "$VALUE" ]; then
        echo "${KEY} (not reported)"
        echo "[REVIEW] $KEY requires attention."
        echo
        return
    fi

    echo "$VALUE"

    if [ "$(printf '%s' "$VALUE" | tr '[:upper:]' '[:lower:]')" = "${KEY} ${EXPECTED}" ]; then
        echo "[PASS] $KEY is configured correctly."
    else
        echo "[REVIEW] $KEY requires attention (expected: ${EXPECTED})."
    fi

    echo
}

echo "--- Authentication & Hardening Settings ---"

check_setting "permitrootlogin" "no"
check_setting "pubkeyauthentication" "yes"
check_setting "passwordauthentication" "no"
check_setting "maxauthtries" "3"
check_setting "x11forwarding" "no"
check_setting "allowtcpforwarding" "no"

echo "=================================="
echo "         AUDIT COMPLETED"
echo "=================================="
