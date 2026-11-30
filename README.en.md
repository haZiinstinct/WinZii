<div align="center">

<img src="docs/banner.svg" alt="WinZii" width="100%">

# WinZii

**Portable Windows toolkit for everyday technician work.**
Run it from a USB stick: clean up, optimize, repair — no installation, no account, no telemetry.

[Deutsch](README.md) · **English**

<sub>**Fully bilingual, German and English** — interface, dialogs, log and reports. The language button sits at the bottom of the sidebar and takes effect immediately, including for values that were already measured.</sub>

![Version](https://img.shields.io/badge/Version-0.8.1-00d4ff?labelColor=0a0a0f&style=flat-square)
![Windows](https://img.shields.io/badge/Windows-10%20%7C%2011-00d4ff?labelColor=0a0a0f&style=flat-square)
![PowerShell](https://img.shields.io/badge/PowerShell-5.1-00d4ff?labelColor=0a0a0f&style=flat-square)
![Install](https://img.shields.io/badge/Install-none-00d4ff?labelColor=0a0a0f&style=flat-square)

[Getting started](#-getting-started) · [Features](#-features) · [Safety](#-safety) · [Known limits](#-known-limits) · [Layout](#-layout) · [Extending](#-extending)

</div>

---

## ✨ Features

| Area | What it does |
| --- | --- |
| **Dashboard** | Windows version, hardware, GPU, monitors, BIOS, RAM slots and (on laptops) battery health including wear, capacity, charge state and cycle count, plus activation, UEFI key detection, BitLocker, antivirus, disks, network, one-click reboot notice when a restart is pending, and snapshot comparison — everything at a glance, including one-click selection of reverted tweaks. |
| **Diagnostics** | Pure read-only analysis without system changes: reads the event logs and translates them into plain language (what happened, what it means, what to do). Plus boot time, reliability history, bluescreen stop codes, disk health, one-click **battery report** (`powercfg /batteryreport`) and **energy report** (`powercfg /energy`). The **stress test** loads processor, memory and drive and finds what stays invisible at idle: cooling at its end, where the clock collapses. |
| **Repair** | Measures first where the problem sits (adapter, IP, router, DNS, internet), then offers the matching one-click fix right away. DNS switching automatically enables encrypted **DNS-over-HTTPS (DoH)** on Windows 11. Plus system & disk repair (**sfc, DISM, chkdsk** with live console streaming), Windows Update cache reset, print queue flush, **Store cache reset**, **icon cache rebuild**, quick virus scan, restore point, automatic clock sync, UEFI firmware Windows activation and **reboot straight to UEFI/BIOS**. |
| **Optimization** | 53 tweaks for speed, telemetry, privacy and security (63 total with AI removal), ordered by recommendation and risk. Each one explained, each one individually reversible — with one-click presets (**Recommended**, **Maximum lean**, **Telemetry only**), live search, filter for pending items and direct Explorer restart. |
| **AI removal** | Finds Copilot, Recall and Click to Do — blocks them by policy or removes them entirely. The blocks also act preventively against feature updates. |
| **Autostart** | Shows everything that starts at sign-in, with publisher (including shortcut targets). Disable instead of delete — reversible at any time. |
| **Cleanup** | First shows where the space went (caches, update leftovers, DirectX/GPU shader caches, browser caches incl. Brave, Vivaldi, Opera & LibreWolf, Windows.old), then deletes selectively. Personal files are excluded. |
| **Programs** | 76 verified programs via winget (incl. PDF24, Bitwarden, LocalSend, NanaZip, CPU-Z, GPU-Z, DDU, UniGetUI, Hasleo Backup, VC++ x86/x64, DirectX) with live search right above the catalog, plus bootstrapping winget itself on LTSC systems. Right at the top: whatever is **already installed but outdated** is measured on demand and updated on request. |
| **Office** | Microsoft 365, Office LTSC 2024 and 2021 via the official Deployment Tool — fully offline from the stick if you want. Plus LibreOffice. |
| **Uninstall** | Instantly searches, sorts (name, size, date) and silently uninstalls installed programs — with safe leftover cleanup (install folder, Start menu, registry with `.reg` backup). Right below: **preinstalled Windows app (bloatware) removal** with one-click safe selection. |
| **Data** | Answers the question before every reinstall: what needs backing up? Profile sizes per account, when an account was last used, Outlook data files, browser profiles, printers, network drives, product keys. Does more than warn about OneDrive placeholders that look like files in Explorer but are empty — it can download them and wait for completion. Exports bookmarks, Wi-Fi credentials, the device list and BitLocker keys, and copies the personal folders to an external drive with robocopy (`/MT:8`), never deleting anything at the source. |
| **Restore** | The other half of the data migration: re-create Wi-Fi networks, bookmarks, printers and network drives from a backup — including one taken on a different machine. Shows up front what fits and what does not: missing printer drivers, browser profiles that do not exist here, and Wi-Fi networks that were saved without their key. |
| **Drivers** | Devices with error codes in plain language instead of numbers. Driver inventory sorted by age — the fastest route to a suspect after bluescreens. Back up drivers to the stick and restore them in one go after reinstalling. And **obtain** them — in stages: Windows Update, then the silent command line of Dell, Lenovo or HP, and for devices still left without a driver, the Microsoft Update Catalog by hardware ID. |
| **Protocol** | Every step is recorded automatically — no forms, no manual typing. Session KPI summary, session history, plus export as a print-ready HTML report or plain-text log. |

---

## 🚀 Getting started

1. Download the latest ZIP from the [releases](https://github.com/haZiinstinct/WinZii/releases) and extract it onto a USB stick (**exFAT or NTFS**, not FAT32 — the Office payloads would not fit).
2. Double-click `Start.bat`.
3. Confirm the administrator prompt.

That is all. WinZii needs no installation, no runtime, no particular drive letter. The folder can have any name and live anywhere — including paths with spaces.

> **Windows shows a blue SmartScreen warning?**
> Click "More info" and then "Run anyway". The warning appears for any unsigned file downloaded from the internet. Every release ships a SHA256 checksum so you can verify the archive before extracting:
> ```powershell
> Get-FileHash .\WinZii-0.8.1.zip -Algorithm SHA256
> ```

**Requirements:** Windows 10 or 11 with administrator rights. PowerShell 5.1 and .NET Framework ship with Windows.

**First run: use test mode.** The toggle in the bottom right logs every change without executing it. `Start.bat` passes switches through — `Start.bat -DryRun` starts straight into test mode, `Start.bat -NoElevate` skips the elevation prompt, `Start.bat -Language de` starts in German (without saving the choice).

---

## 🛡 Safety

A tool that reaches deep into the system must know the way back:

- **Restore point** before every larger intervention (optional, on by default).
- **Registry export** of every touched key as a `.reg` file.
- **Undo file** with the exact prior state of every single action — the "revert changes" button restores it.
- **Test mode** that only logs.
- **Confirmation before every intervention**, listing exactly what will happen.

Everything lands under `backups\<hostname>\<timestamp>\`.

What does **not** happen: no telemetry, no outbound connections except operations you explicitly trigger (winget, Office, LibreOffice, Microsoft Update Catalog driver lookup, Windows Update, vendor tools) and the optional GitHub version check, which only runs after one-time consent — full list in [SECURITY.md](SECURITY.md). No deletion of personal files. The Downloads folder is only measured, never emptied.

Two exports intentionally write secrets in plain text to the stick, each behind its own confirmation: the **Wi-Fi export with keys** and the **BitLocker recovery keys**. Do not hand the stick to strangers afterwards. Details in [SECURITY.md](SECURITY.md) (German).

> **No warranty.** WinZii modifies Windows at a low level. Use at your own risk — review in test mode first, let it create a restore point before larger interventions, and back up customer data beforehand.

---

## ⚠ Known limits

To be blunt, so nobody gets surprised: WinZii was developed on **one** machine — Windows 11 Enterprise, German locale, a desktop without battery, Wi-Fi, BitLocker or OneDrive. Since 0.4.1 a second device joins in: a notebook with a battery and Wi-Fi, where the acceptance run from [docs/ABNAHME.md](docs/ABNAHME.md) takes place. Whatever has been checked there is listed below as checked.

| Area | Status |
| --- | --- |
| **Windows 10** | The version switch works (51 tweaks for both systems, 11 Windows-11-only, 1 Windows-10-only), but a full run never happened there. |
| **Non-German Windows** | Every non-interactive check runs on an **English** Windows server during the release workflow, and `Test-Parsers.ps1` covers real German **and** English output. What remains untested is what real Windows tools return on a live non-German machine (`sfc`, `DISM`, `chkdsk`, `manage-bde`). Point 13 of the acceptance list covers it. |
| **Battery** | Verified on the notebook: wear, capacity and charge state are measured and shown on the dashboard only on battery-powered devices; desktops stay completely free of battery rows. |
| **Wi-Fi** | Connection check, internet access and, since 0.5.1, downloads verified over Wi-Fi with no cable in the machine: 93 MB in 32 s, an install through winget including the follow-up check, and a failed download leaves nothing half-finished behind. |
| **BitLocker, OneDrive** | The "not present" path is verified and reports cleanly, on the notebook additionally cross-checked against `manage-bde`. An encrypted volume and a OneDrive with placeholders are still missing. |
| **Third-party antivirus** | Since 0.5.3 the security card reads the Security Center first and names every enabled scanner — verified on the notebook with Malwarebytes running alongside Defender. The Norton or McAfee case with Defender in **passive mode** is derived from that, not observed: it reports "Defender passive" with no false warning. Whether such a scanner stops WinZii itself only a machine running one can tell. |
| **Downloading Office** | Cancelling ends the deployment tool, **not** the download: the fetching is done by the Windows Click-to-Run service, which carries on in the background. During the acceptance run the folder grew from 39 MB to 2.5 GB after the cancel. WinZii says so in the log and names the folder to delete; since 0.4.1 a partial cache is reliably reported as incomplete. |
| **FAT32 media** | Since 0.5.3 verified on a virtual FAT32 disk: WinZii starts from it, the dashboard shows the notice bar, and the Office download is refused **before** the 4 GB limit bites. A real FAT32 stick is still missing. |
| **Leftover cleanup after uninstalling** | The rules and the whole chain — find, back up, remove — are covered by more than a hundred checks in `tools\Test-Undo.ps1`. Since 0.5.1 it has also faced real uninstallers, on a machine with 53 programs grown over the years; that run found two bugs, both fixed (see the [CHANGELOG](CHANGELOG.md)). Two things hold permanently: **deleted folders are gone for good** — only registry keys are backed up — and the search is deliberately narrow. It would rather miss a leftover than touch another program's folder — since 0.5.1 not even when the vendor itself records the whole family's shared folder as the install location. |
| **Vendor tools** | Untested. The development machine is a self-build, and the acceptance laptop comes from none of the three vendors with a silent command line. What could be tested without the hardware was: the winget IDs in the catalog are checked against the source, and the "cannot be found" path is the one WinZii takes when a path is wrong. Whether Dell Command, the Thin Installer or the Image Assistant really run through with these arguments is only known on a machine that has them. |
| **Update Catalog** | The most brittle spot in the whole tool, and deliberately so: Microsoft offers no interface for the catalog, so the search page is read. If its layout changes, WinZii finds nothing — it goes empty cleanly, but it does not notice. The search itself has run; downloading and installing a catalog driver never has, because neither machine is missing a driver. |
| **Stress test** | Run on the development machine, a desktop with fixed cooling: the clock held 3801 of 3801 MHz, the drive measured 574 MB/s writing and 1809 reading, and the unbuffered read loop returns every byte. The very case it was built for — a throttled laptop — is therefore missing. And this machine reports no temperatures at all; the "not measurable" path is tested, the other one is not. |
| **Activating Windows** | The key from the firmware is read — this machine has none stored, so the empty case is what has been tested. Installing a firmware key and activating is untested: that needs a machine whose activation you may put at risk. |
| **Driver backup, Office install** | Verified read-only, never executed end to end. |
| **Restoring printers** | Fully exercised in the Sandbox: pulling the driver from the driver store, creating the network port, adding the printer, and not duplicating it on a second run. What remains untested is a printer on real hardware — USB ports only appear once the device is attached and are deliberately skipped. |
| **Restoring Wi-Fi** | Profile files are read correctly and a failure is reported cleanly. Actually creating a profile could never be verified — neither the development machine nor the Sandbox has a Wi-Fi adapter. |
| **Small screens** | The window needs at least 1000 × 560 device-independent pixels and shrinks itself to the working area. At 1092 × 614 — a 1366-wide laptop at 125 % — everything checks out: the console starts collapsed, the sidebar scrolls the active entry into view, nothing sits outside the window. Below 1200 px window width the cards switch to two columns — with three, a card is left 117 px for its value, and a serial number, IP address or account name does not fit in one piece. `tools\Test-Layout.ps1` measures this. With 0.5.3 checked on the notebook itself rather than forced: the window holds its minimum when dragged smaller, and the first-run dialog fits inside. |

**Verified in Windows Sandbox** (`tools\Start-SandboxTest.ps1`, a pristine Windows 11 without winget): launcher startup, applying real tweaks and reverting them, network diagnosis, the winget bootstrap, finding and reading a backup, adding a network printer including its driver, and a real file migration with subfolders — all on a system that knows nothing about this project. Most recently with 0.5.3 on the notebook, over its Wi-Fi: 42 checks, no failures.

Feedback from other systems is very welcome — especially from Windows 10 and non-German installations.

---

## 🖼️ Interface

Dark theme in the haZii style, German or English, with a resizable live-streaming console: every action is visible while it runs. Long operations never block the UI.

<img src="docs/screenshot-dashboard.png" alt="WinZii dashboard" width="100%">

Fourteen pages in five groups, also reachable through the header search (**Ctrl+K**):

```
// SYSTEM        Dashboard · Diagnostics · Repair
// OPTIMIZE      Optimization · AI removal · Autostart · Cleanup
// SOFTWARE      Programs · Office · Uninstall
// TAKE OVER     Data · Restore · Drivers
// WRAP-UP       Protocol
```

---

## 🛠 Layout

```
WinZii/
├─ Start.bat              double-click entry point
├─ src/
│  ├─ launcher.ps1        elevation, unblocking, STA start
│  ├─ main.ps1            window, navigation and module setup
│  ├─ modules/            logic (Optimizer, Cleanup, Apps, Office, Diagnostics …)
│  ├─ pages/              per-page UI logic
│  ├─ xaml/               UI: Theme.xaml + one file per page
│  └─ templates/          template for the HTML report
├─ data/                  catalogs as JSON — extend the tool here
├─ assets/fonts/          JetBrains Mono and Inter (SIL OFL 1.1, see below)
├─ tools/                 dev checks and the release build script
├─ docs/                  banner and screenshot for the readme
├─ offline/               cache for Office packages, drivers and data
├─ logs/ backups/ reports/  per-computer results
```

**Tech:** PowerShell 5.1 with WPF. No compilation, no dependencies — the code is readable and directly editable. Long operations run in their own runspaces so the UI stays responsive.

---

## 🔧 Extending

All content lives in `data/` as JSON. New entries need zero lines of code — the file formats are documented in the German readme, the fields are self-explanatory. Validate after every change:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools\Test-Catalogs.ps1
```

Contribution guidelines (including the **UTF-8 BOM requirement** for all `.ps1`/`.xaml` files — PowerShell 5.1 reads files without a BOM as ANSI and destroys non-ASCII text) are in [CONTRIBUTING.md](CONTRIBUTING.md) (German). Version history: [CHANGELOG.md](CHANGELOG.md) (German).

---

## 🧪 Development

The release workflow (`.github/workflows/release.yml`) runs every non-interactive check below on an English Windows Server before packaging a tag.

| Tool | Purpose |
| --- | --- |
| `tools\Test-Smoke.ps1` | Syntax, XAML, catalogs, encoding and log levels in one pass |
| `tools\Test-Catalogs.ps1` | Catalogs: required fields, references, winget IDs, code tables |
| `tools\Test-Pages.ps1` | Loads every page and checks the launcher start |
| `tools\Test-Layout.ps1` | Opens every page at 1000×560 and measures whether a word breaks mid-word |
| `tools\Test-Contrast.ps1` | Text and surface contrast against WCAG 2.1 |
| `tools\Test-Dialogs.ps1` | Every dialog closes three ways (Escape, click beside it, close button) |
| `tools\Test-Process.ps1` | Exit codes of external programs, including inside a background runspace |
| `tools\Test-Undo.ps1` | Backup and undo on a dedicated registry key. **As administrator it briefly changes the active power plan** and always restores it |
| `tools\Test-Report.ps1` | Foreign text in the HTML report stays text — injection patterns in cards and tables |
| `tools\Test-Modules.ps1` | Toolbox, AI removal, autostart, stress test, snapshot, command palette, version check — logic without touching the system |
| `tools\Test-Office.ps1` | Office cache and deployment configuration |
| `tools\Test-Language.ps1` | Language files: same keys, placeholders and cultures |
| `tools\Test-LanguageSwitch.ps1` | Starts WinZii, switches language at runtime and checks measured texts follow |
| `tools\Test-Parsers.ps1` | Parsing of sfc, pnputil, Security Center and winget output against real German **and** English wording |
| `tools\Invoke-Analyzer.ps1` | PSScriptAnalyzer targeting PowerShell 5.1; warnings fail the build |
| `tools\Repair-Encoding.ps1` | Enforces UTF-8 with BOM for `.ps1`/`.xaml`, without BOM for JSON, Markdown, HTML |
| `tools\New-Release.ps1` | Builds the release ZIP and SHA256 checksum; `-Release` checks version strings and a clean tree first |
| `tools\New-Icon.ps1` | Redraws `assets\winzii.ico` |
| `tools\WinZii.wsb` | Windows Sandbox for safe trying out (read-only) |
| `tools\WinZii-Schreibend.wsb` | Same with write access. Maps the whole folder, including `backups\` with plaintext keys |
| `tools\Start-SandboxTest.ps1` | Self-test in the sandbox on a copy without `backups\`, `logs\` and `offline\`; results in `sandbox-staging\sandbox-ergebnis\` |

---

## 📄 License

**WinZii** is MIT-licensed — see [LICENSE](LICENSE).

**The bundled fonts are not.** [Inter](https://github.com/rsms/inter) and [JetBrains Mono](https://github.com/JetBrains/JetBrainsMono) under `assets/fonts/` are licensed under the **SIL Open Font License 1.1**; the license texts sit next to them as `OFL-Inter.txt` and `OFL-JetBrainsMono.txt`.

The AI-removal techniques draw on [zoicware/RemoveWindowsAI](https://github.com/zoicware/RemoveWindowsAI); the portable-toolkit approach on [Chris Titus WinUtil](https://github.com/christitustech/winutil).

---

<div align="center">

Built by haZii · `// code:` [**haZii.org**](https://hazii.org)

</div>
