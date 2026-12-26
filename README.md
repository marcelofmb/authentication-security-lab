# Authentication Security Lab

A controlled authentication and password security testing lab built with **Kali Linux** and **Ubuntu Server** inside an isolated homelab environment. It pairs basic SSH login and password checks with defensive log analysis and `sshd` configuration auditing.

> **Authorized Use Only:** These scripts are intended strictly for systems you own or have explicit permission to test (such as your own local lab VMs).

## Lab Layout

- **Target Host:** Ubuntu Server running OpenSSH (`sshd`)
- **Client / Test Host:** Kali Linux VM
- **Contents:**
  - `bash/ssh_config_audit.sh` — Checks effective `sshd -T` settings against basic hardening defaults (`PermitRootLogin`, `PubkeyAuthentication`, `PasswordAuthentication`, `MaxAuthTries`, `X11Forwarding`, `AllowTcpForwarding`).
  - `bash/ssh_login_test.sh` — Runs a single-prompt SSH login test against a target lab VM.
  - `python/auth_log_analyzer.py` — Counts failed SSH password attempts per IPv4/IPv6 source in `/var/log/auth.log` and flags sources with 5 or more failures.
  - `python/password_auditor.py` — Checks a test password interactively against basic length and character-class rules (never echoed or logged).
  - `samples/sample_auth.log` — Sanitized RFC 5737 / RFC 3849 sample log so you can test `auth_log_analyzer.py` immediately without a VM.

## Quick Start

### 1. Analyze SSH failed login attempts (`auth_log_analyzer.py`)

Try it directly against the bundled sample log:

```bash
python3 python/auth_log_analyzer.py samples/sample_auth.log
```

Sample output:

```text
--- SSH AUTHENTICATION REPORT ---
IP: 192.0.2.15 | Failed attempts: 6
[WARNING] Multiple failed login attempts detected.
IP: 198.51.100.42 | Failed attempts: 2
IP: 2001:db8::7 | Failed attempts: 1

Analysis completed.
```

On an Ubuntu Server host, copy `/var/log/auth.log` to a readable location first:

```bash
sudo cp /var/log/auth.log ~/auth.log
sudo chown "$USER":"$USER" ~/auth.log
python3 python/auth_log_analyzer.py ~/auth.log
```

### 2. Audit effective SSH daemon configuration (`ssh_config_audit.sh`)

```bash
chmod +x bash/ssh_config_audit.sh
./bash/ssh_config_audit.sh
```

### 3. Check password complexity rules (`password_auditor.py`)

```bash
python3 python/password_auditor.py
```

### 4. Run a single-prompt SSH login test (`ssh_login_test.sh`)

```bash
chmod +x bash/ssh_login_test.sh
./bash/ssh_login_test.sh
```

## License

[MIT](LICENSE)
