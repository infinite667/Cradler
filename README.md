# Cradler V3 — Windows Security Research

<div align="center">

![Language: Shell](https://img.shields.io/badge/Language-Shell-4EAA25?style=flat-square) ![Target: Windows](https://img.shields.io/badge/Target-Windows-0078D6?style=flat-square) ![Project: Security Research](https://img.shields.io/badge/Project-Security%20Research-5B6CFF?style=flat-square)

*A Windows security-research project examining command obfuscation, delivery, and persistence techniques.*

**Developed by [Murat Mehmeti — infinite667](https://github.com/infinite667)**

</div>

---

## Table of Contents

- [Overview](#overview)
- [Technical Details](#technical-details)
- [Features](#features)
- [Requirements](#requirements)
  - [Kali Linux](#kali-linux)
  - [Windows](#windows)
- [How It Works](#how-it-works)
- [Testing on Kali Linux](#testing-on-kali-linux)
  - [Step 1 — Prepare the scripts](#step-1-prepare-the-scripts)
  - [Step 2 — Payload preparation](#step-2-payload-preparation)
  - [Step 3 — HTTP server](#step-3-http-server)
  - [Step 4 — Metasploit and Armitage](#step-4-metasploit-and-armitage)
  - [Step 5 — Cradle generation](#step-5-cradle-generation)
- [Testing on Windows](#testing-on-windows)
  - [Step 1 — Elevated Command Prompt](#step-1-elevated-command-prompt)
  - [Step 2 — Generated command](#step-2-generated-command)
  - [Step 3 — Restart observation](#step-3-restart-observation)
- [Expected Results](#expected-results)
- [Known Issues](#known-issues)
  - [Filename Mismatch](#filename-mismatch)
  - [Missing Files](#missing-files)
  - [Marker Validation](#marker-validation)
  - [Recovery Limitations](#recovery-limitations)
- [Security Impact](#security-impact)
  - [MITRE ATT&CK Mapping](#mitre-attck-mapping)
- [Cleanup](#cleanup)
- [Researcher](#researcher)
  - [Murat Mehmeti](#murat-mehmeti)
- [Disclaimer](#disclaimer)
- [Maintainer](#maintainer)

---

</div>


## Overview

**Cradler V3** is a Bash-based cybersecurity research project designed to investigate the abuse of legitimate Windows functionality for command execution, payload delivery, persistence and forensic artifact manipulation.

The project combines character-index command obfuscation, Windows CertUtil, scheduled tasks and Metasploit-related components to study endpoint security boundaries.

It is intended for controlled laboratory research and analysis of Windows detection and recovery mechanisms.

---

## Technical Details

| Property | Description |
|---|---|
| Project | Cradler V3 |
| Platform | Microsoft Windows |
| Research Environment | Kali Linux |
| Language | Bash |
| Payload Framework | Metasploit |
| Session Management | Armitage |
| Delivery Research | HTTP / CertUtil |
| Obfuscation | Character-index reconstruction |
| Persistence Research | Windows Task Scheduler |
| Execution Context | SYSTEM task configuration |
| Forensic Research | Windows Prefetch |
| Status | Experimental |

---

## Features

- Character-index command obfuscation.
- Living-off-the-land execution research.
- HTTP-based file delivery.
- Windows command-line execution analysis.
- Metasploit payload research.
- Scheduled-task persistence analysis.
- Windows Prefetch manipulation research.
- Cleanup and restoration component.

---

## Requirements

### Kali Linux

- Bash
- Python 3
- Metasploit Framework
- Armitage

### Windows

- Windows 10 or Windows 11 test VM
- Windows Command Prompt
- Administrative access for the original laboratory scenario
- Isolated virtual network
- VM snapshot for recovery

---

## How It Works

The supplied implementation is organized around five stages:

1. **Payload preparation:** The Linux component references a Metasploit-generated Windows executable.
2. **HTTP delivery:** A Python HTTP server provides the resource delivery mechanism.
3. **Session infrastructure:** Metasploit and Armitage components support session research.
4. **Command generation:** The cradle script constructs an obfuscated Windows command.
5. **Windows execution:** The original notes describe execution within an elevated Windows session and subsequent restart-persistence observation.

The generated command also contains privileged scheduled-task configuration and changes to Windows Prefetch behavior.

---

## Testing on Kali Linux

The following stages follow the order documented in `Stuff On Kali.txt`.

### Step 1 — Prepare the scripts

The source notes begin by assigning executable permissions:

```bash
chmod +x lab-cradle-v3.sh build-payload.sh serve.sh run-armitage.sh
```

**Note:** The actual archive contains `Cradler-v3.sh`, not `lab-cradle-v3.sh`, and does not contain `run-armitage.sh`.

### Step 2 — Payload preparation

The source notes describe generating a Windows x64 Meterpreter executable using `build-payload.sh` and a laboratory callback address.

This stage is part of the original remote-access deployment workflow; operational payload-generation instructions are not reproduced here.

### Step 3 — HTTP server

The supplied `serve.sh` component uses Python's HTTP server to expose files from the project's `www` directory on port 8000.

The source notes start this service in the background as part of their test sequence.

### Step 4 — Metasploit and Armitage

The Kali instructions reference:

- A Metasploit resource configuration named `handler.rc`.
- A background session handler.
- A separate Armitage launcher named `run-armitage.sh`.

The archive contains `Armitage Commands.txt`, but not the two launcher/configuration files under the names expected by the testing notes.

### Step 5 — Cradle generation

The original notes direct the researcher to generate a Windows command using the main cradle script, save its output as `cradle.txt`, and inspect the contents.

The source includes the following read-only inspection command:

```bash
cat cradle.txt
```

The actual generator currently fails marker validation before it can produce its output.

The generated command is designed to retrieve and execute a program while modifying Windows persistence and forensic settings. Its operational execution is excluded from this public testing guide.

---

## Testing on Windows

The following describes the sequence recorded in `Stuff On Windows.txt`.

### Step 1 — Elevated Command Prompt

The source notes specify an elevated `cmd.exe` session.

### Step 2 — Generated command

The notes instruct the researcher to paste the contents of the generated `cradle.txt` file into that session.

Because this executes the payload and establishes privileged persistence, it should not be performed on a production endpoint. An executable deployment command is not reproduced here.

### Step 3 — Restart observation

The original Windows notes describe rebooting the VM and observing whether a second session appears in Armitage approximately 30 seconds later.

This is the expected behavior claimed by the source notes, not an independently verified test result.

---

## Expected Results

| Stage | Source-Documented Outcome |
|---|---|
| Payload preparation | Windows executable generated |
| HTTP delivery | Resource hosted on port 8000 |
| Metasploit | Session handler initialized |
| Armitage | Session interface available |
| Cradle generator | Windows command generated |
| Windows execution | Initial remote session expected |
| Restart | Additional session expected |
| Persistence | Scheduled task intended to retain execution |

These outcomes reflect the intended workflow. They have not all been independently validated.

---

## Known Issues

### Filename Mismatch

The Kali notes reference `lab-cradle-v3.sh`, while the archive contains `Cradler-v3.sh`.

### Missing Files

The instructions reference `run-armitage.sh` and `handler.rc`, neither of which is present with that filename.

### Marker Validation

The generator expects a 64-character marker, but its configured marker is only 47 characters long.

Consequently, the generator exits before producing the intended command.

### Recovery Limitations

The supplied cleanup script restores a predefined Prefetch value rather than the exact original setting and cannot recover deleted forensic evidence.

---

## Security Impact

The behaviors researched by Cradler include:

- Unauthorized command execution.
- Remote-access payload delivery.
- Privileged scheduled-task creation.
- Persistence across user sessions.
- Changes to Windows forensic configuration.
- Potential endpoint compromise.

### MITRE ATT&CK Mapping

| Technique | ID |
|---|---|
| Command and Scripting Interpreter | T1059 |
| Obfuscated Files or Information | T1027 |
| Ingress Tool Transfer | T1105 |
| Scheduled Task | T1053.005 |
| Modify Registry | T1112 |
| File Deletion | T1070.004 |

---

## Cleanup

The archive includes `uncradle.sh`, which is intended to stop associated processes, remove the scheduled task, delete the research executable and restore a predefined Prefetch setting.

The original Kali and Windows testing notes do not provide a cleanup command.

For reliable laboratory recovery, restore the Windows VM from a trusted snapshot. The supplied cleanup script does not guarantee complete restoration.

---

## Researcher

<div align="center">

### Murat Mehmeti

**Cybersecurity Research | Penetration Testing | IT Security**

[![GitHub](https://img.shields.io/badge/GitHub-infinite667-181717?style=for-the-badge&logo=github)](https://github.com/infinite667)

</div>

---

## Disclaimer

Cradler V3 is intended for educational purposes, authorized cybersecurity research and controlled laboratory environments.

The supplied implementation contains remote-access, persistence and forensic-modification functionality.

Unauthorized deployment, access or modification of third-party systems is prohibited.

---

<div align="center">


**Execution. Persistence. Detection.**

**Murat Mehmeti | infinite667**

*Understand the technique. Strengthen the defense.*

[![GitHub](https://img.shields.io/badge/Follow-infinite667-black?style=for-the-badge&logo=github)](https://github.com/infinite667)

</div>

## Maintainer

Murat Mehmeti — [infinite667](https://github.com/infinite667).
