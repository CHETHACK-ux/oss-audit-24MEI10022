# OSS Audit — Python
**Course:** Open Source Software (NGMC)
**Student Name:** Chetan Sharma
**Roll Number:** 24MEI10022
**Chosen Software:** Python (PSF License)

---

## About This Project
This repository is part of "The Open Source Audit" capstone project. This repository contains five shell scripts that demonstrate practical Linux skills while exploring the open-source philosophy behind Python.

---

## Scripts Overview

| Script | File | Purpose |
|--------|------|---------|
| Script 1 | `script1_system_identity.sh` | Displays a system welcome screen with kernel, user, uptime, and license info |
| Script 2 | `script2_package_inspector.sh` | Checks if Python is installed, shows version, and prints FOSS philosophy notes |
| Script 3 | `script3_disk_permission_auditor.sh` | Audits key Linux directories for permissions, ownership, and disk usage |
| Script 4 | `script4_log_analyzer.sh` | Reads a log file, counts keyword occurrences, shows last 5 matching lines |
| Script 5 | `script5_manifesto_generator.sh` | Interactively generates a personalised open source philosophy statement |

---

## How to Run Each Script

### Prerequisites
- A Linux system (Ubuntu/Debian recommended) or WSL on Windows
- Python 3 installed: `sudo apt install python3`
- Make scripts executable before running

### Setup (run once)
```bash
chmod +x script1_system_identity.sh
chmod +x script2_package_inspector.sh
chmod +x script3_disk_permission_auditor.sh
chmod +x script4_log_analyzer.sh
chmod +x script5_manifesto_generator.sh
```

### Script 1 — System Identity Report
```bash
./script1_system_identity.sh
```
No arguments needed. Displays system info and license details.

### Script 2 — FOSS Package Inspector
```bash
./script2_package_inspector.sh
```
No arguments needed. Checks for Python installation and prints philosophy notes.

### Script 3 — Disk and Permission Auditor
```bash
./script3_disk_permission_auditor.sh
```
No arguments needed. Audits `/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`, and Python directories.

### Script 4 — Log File Analyzer
```bash
./script4_log_analyzer.sh /var/log/syslog error
```
- Argument 1: Path to log file (e.g. `/var/log/syslog` or `/var/log/dpkg.log`)
- Argument 2: Keyword to search for (default: `error`)

```bash
# Examples:
./script4_log_analyzer.sh /var/log/dpkg.log install
./script4_log_analyzer.sh /var/log/syslog warning
```

### Script 5 — Open Source Manifesto Generator
```bash
./script5_manifesto_generator.sh
```
Interactive script. Answer 3 questions when prompted. Saves manifesto to `manifesto_[username].txt`.

---

## Dependencies
| Dependency | Purpose | Install |
|-----------|---------|---------|
| bash | Shell interpreter | Pre-installed on all Linux systems |
| python3 | Audited software | `sudo apt install python3` |
| coreutils | `ls`, `du`, `date`, `cut`, `awk` | Pre-installed |
| grep | Text searching in logs | Pre-installed |
| dpkg | Package info (Debian/Ubuntu) | Pre-installed on Ubuntu |

---

## License
Scripts in this repository are submitted as part of an academic project.
Python is licensed under the [PSF License](https://docs.python.org/3/license.html).
The Linux kernel is licensed under [GPL v2](https://www.gnu.org/licenses/old-licenses/gpl-2.0.html).
