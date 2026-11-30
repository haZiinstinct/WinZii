<div align="center">

<img src="docs/banner.svg" alt="WinZii" width="100%">

# WinZii

**Portables Windows-Werkzeug für die tägliche Technikerarbeit.**
Vom USB-Stick starten, aufräumen, optimieren, reparieren — ohne Installation, ohne Konto, ohne Telemetrie.

**Deutsch** · [English](README.en.md)

<sub>A Windows maintenance toolkit for IT technicians. Fully bilingual German/English — interface, dialogs, log and reports.</sub>

![Version](https://img.shields.io/badge/Version-0.8.1-00d4ff?labelColor=0a0a0f&style=flat-square)
![Windows](https://img.shields.io/badge/Windows-10%20%7C%2011-00d4ff?labelColor=0a0a0f&style=flat-square)
![PowerShell](https://img.shields.io/badge/PowerShell-5.1-00d4ff?labelColor=0a0a0f&style=flat-square)
![Installation](https://img.shields.io/badge/Installation-keine-00d4ff?labelColor=0a0a0f&style=flat-square)

[Loslegen](#-loslegen) · [Funktionen](#-funktionen) · [Sicherheit](#-sicherheit) · [Grenzen](#-bekannte-grenzen) · [Aufbau](#-aufbau) · [Erweitern](#-erweitern)

</div>

---

## ✨ Funktionen

| Bereich | Was es tut |
| --- | --- |
| **Dashboard** | Windows-Version, Hardware, Grafik, Bildschirme, BIOS, RAM-Steckplätze und (auf Laptops) Akkuzustand samt Verschleiß, Kapazität, Ladestand und Zyklen, dazu Aktivierung, UEFI-Schlüssel-Erkennung, BitLocker, Virenschutz, Datenträger, Netzwerk, Klick-Neustart bei ausstehendem Reboot und Momentaufnahme-Vergleich — alles auf einen Blick, inklusive Klick-Sprung zu zurückgedrehten Optimierungen. |
| **Diagnose** | Reine Bestandsaufnahme ohne Systemeingriffe: Wertet die Ereignisprotokolle aus und übersetzt sie in Klartext (was passiert ist, was es bedeutet, was zu tun ist). Dazu Startdauer, Zuverlässigkeitsverlauf, Bluescreen-Stoppcodes, Datenträgerzustand, 1-Klick-**Akkubericht** (`powercfg /batteryreport`) und **Energiebericht** (`powercfg /energy`). Der **Belastungstest** lastet Rechenwerk, Speicher und Datenträger aus und findet, was im Leerlauf unsichtbar bleibt: eine Kühlung am Ende, an der der Takt einbricht. |
| **Reparatur** | Misst erst, wo es klemmt (Netzwerkkarte, IP, Router, Namensauflösung, Internet), und bietet direkt die passende 1-Klick-Behebung an. DNS-Wechsel aktiviert unter Windows 11 automatisch verschlüsseltes **DNS-over-HTTPS (DoH)**. Dazu Systemdatei- & Dateisystemreparatur (**sfc, DISM, chkdsk** mit Live-Konsole), Windows-Update-Zwischenspeicher, Druckwarteschlange, **Store-Cache-Reset**, **Icon-Cache-Neuaufbau**, Virenschnellprüfung, Wiederherstellungspunkt, automatischer Zeitabgleich, Windows-Aktivierung aus der UEFI-Firmware und **Neustart direkt ins UEFI/BIOS**. |
| **Optimierung** | 53 Eingriffe für Geschwindigkeit, Telemetrie, Datenschutz und Sicherheit (insgesamt 63 mit KI-Entfernung), nach Empfehlung und Risiko sortiert. Jeder mit Begründung, jeder einzeln zurücknehmbar — mit 1-Klick-Voreinstellungen (**Empfohlen**, **Maximal schlank**, **Nur Telemetrie**), Live-Suche, Filter für noch offene Punkte und direktem Explorer-Neustart. |
| **KI-Entfernung** | Findet Copilot, Recall und Click to Do — sperrt sie per Richtlinie oder entfernt sie ganz. Die Sperren wirken auch vorbeugend gegen Funktionsupdates. |
| **Autostart** | Zeigt alles, was beim Anmelden mitstartet, samt Herausgeber (auch für Verknüpfungen). Abschalten statt löschen, jederzeit umkehrbar. |
| **Bereinigung** | Zeigt erst, wo wie viel Platz liegt (Zwischenspeicher, Update-Reste, DirectX-/GPU-Shader-Caches, Browser-Caches inkl. Brave, Vivaldi, Opera & LibreWolf, Windows.old), dann wird gezielt gelöscht. Persönliche Dateien sind ausgeschlossen. |
| **Programme** | 76 geprüfte Programme über winget (inkl. PDF24, Bitwarden, LocalSend, NanaZip, CPU-Z, GPU-Z, DDU, UniGetUI, Hasleo Backup, VC++ x86/x64, DirectX) mit Live-Suche direkt über dem Katalog sowie Nachinstallation von winget selbst für LTSC-Systeme. Dazu ganz oben die andere Hälfte: Was **schon installiert, aber veraltet** ist, wird auf Klick gemessen und aktualisiert. |
| **Office** | Microsoft 365, Office LTSC 2024 und 2021 über das offizielle Bereitstellungswerkzeug — auf Wunsch komplett offline vom Stick. Dazu LibreOffice. |
| **Deinstallieren** | Installierte Programme blitzschnell suchen, sortieren (Name, Größe, Datum) und still entfernen — samt sicherer Restesuche (Installationsordner, Startmenü, Registry mit `.reg`-Backup). Darunter die **Entfernung vorinstallierter Windows-Apps (Bloatware)** inkl. 1-Klick-Auswahl sicherer Pakete. |
| **Daten** | Beantwortet vor der Neuinstallation: Was muss gesichert werden? Profilgrößen je Konto, wann ein Konto zuletzt benutzt wurde, Outlook-Dateien, Browser-Profile, Drucker, Netzlaufwerke, Produktschlüssel. Warnt nicht nur vor OneDrive-Platzhaltern, die im Explorer wie Dateien aussehen und leer sind, sondern lädt sie auf Wunsch herunter und wartet auf den Abschluss. Exportiert Lesezeichen, WLAN-Zugänge, Geräteliste und BitLocker-Schlüssel — und kopiert die persönlichen Ordner mit robocopy (`/MT:8`) auf eine externe Platte, ohne an der Quelle etwas zu löschen. |
| **Zurückspielen** | Die andere Hälfte des Datenumzugs: WLAN-Netze, Lesezeichen, Drucker und Netzlaufwerke aus einer Sicherung wieder anlegen — auch aus der eines anderen Rechners. Zeigt vorher, was passt und was nicht: fehlende Druckertreiber, Browser-Profile, die es hier nicht gibt, und WLAN-Netze, die ohne Schlüssel gesichert wurden. |
| **Treiber** | Geräte mit Fehlercode im Klartext statt als Nummer. Treiberbestand nach Alter sortiert — bei Bluescreens der schnellste Weg zum Verdächtigen. Treiber auf den Stick sichern und nach dem Neuaufsetzen in einem Rutsch zurückspielen. Und sie **beschaffen** — in Stufen: Windows Update, dann das stille Kommandozeilenwerkzeug von Dell, Lenovo oder HP, und für Geräte, die dann immer noch ohne Treiber dastehen, der Microsoft Update-Katalog über die Hardware-Kennung. |
| **Protokoll** | Jeder Schritt wird vollautomatisch mitgeschrieben — ohne Formulare oder manuelle Eingaben. Übersicht der Sitzung mit Kennzahlen, Sitzungsverlauf sowie Export als druckoptimierter HTML-Bericht oder schlichtes Textprotokoll. |

---

## 🚀 Loslegen

1. Aktuelles ZIP aus den [Releases](https://github.com/haZiinstinct/WinZii/releases) laden und auf einen USB-Stick entpacken (**exFAT oder NTFS**, nicht FAT32 — sonst passen die Office-Pakete nicht drauf).
2. `Start.bat` doppelklicken.
3. Die Abfrage der Administratorrechte bestätigen.

Das war alles. WinZii braucht keine Installation, keine Laufzeitumgebung und keinen bestimmten Laufwerksbuchstaben. Der Ordner darf heißen, wie er will, und an jeder Stelle liegen — auch in einem Pfad mit Leerzeichen.

> **Windows meldet sich mit einem blauen Hinweis?**
> Auf »Weitere Informationen« und dann »Trotzdem ausführen« klicken. Der Hinweis erscheint bei jeder Datei aus dem Internet, die nicht kostenpflichtig signiert wurde. Zu jedem Release gehört eine SHA256-Prüfsumme — damit lässt sich das Archiv vor dem Entpacken abgleichen:
> ```powershell
> Get-FileHash .\WinZii-0.8.1.zip -Algorithm SHA256
> ```

**Voraussetzungen:** Windows 10 oder 11 mit Administratorrechten. PowerShell 5.1 und .NET Framework sind in Windows enthalten.

**Erster Start empfohlen im Testmodus:** Der Schalter unten rechts protokolliert alle Änderungen, ohne sie auszuführen. So lässt sich jede Aktion vorher ansehen. `Start.bat` reicht Schalter durch — `Start.bat -DryRun` startet gleich im Testmodus, `Start.bat -NoElevate` ohne Rechteanforderung, `Start.bat -Language en` auf Englisch (ohne die Wahl zu speichern).

---

## 🛡 Sicherheit

Ein Werkzeug, das tief ins System eingreift, muss den Weg zurück kennen:

- **Wiederherstellungspunkt** vor jedem größeren Eingriff (auf Wunsch, standardmäßig an).
- **Registry-Export** jedes berührten Schlüssels als `.reg`-Datei.
- **Undo-Datei** mit dem exakten Zustand vor jeder Einzelaktion — der Knopf »Änderungen zurücknehmen« stellt ihn wieder her.
- **Testmodus**, der nur protokolliert.
- **Nachfrage vor jedem Eingriff**, mit genauer Auflistung, was passiert.

Alles landet unter `backups\<Computername>\<Zeitstempel>\`.

Was **nicht** passiert: keine Telemetrie, keine Verbindung nach außen außer für ausdrücklich angestoßene Vorgänge (winget, Office, LibreOffice, Treibersuche im Update-Katalog, Windows Update, Herstellerwerkzeuge) und die Versionsprüfung bei GitHub, die nur nach einmaliger Zustimmung läuft — Liste in [SECURITY.md](SECURITY.md). Kein Löschen persönlicher Dateien. Der Download-Ordner wird nur ausgewertet, nie geleert.

Zwei Ausgaben schreiben absichtlich Geheimnisse im Klartext auf den Datenträger, jeweils hinter einer eigenen Bestätigung: der **WLAN-Export mit Schlüsseln** und die **BitLocker-Wiederherstellungsschlüssel**. Der Stick gehört danach nicht in fremde Hände. Einzelheiten in [SECURITY.md](SECURITY.md).

> **Ohne Gewähr.** WinZii greift tief in Windows ein. Die Nutzung erfolgt auf eigene Verantwortung — erst im Testmodus ansehen, vor größeren Eingriffen einen Wiederherstellungspunkt anlegen lassen, und bei Kundendaten vorher sichern.

---

## ⚠ Bekannte Grenzen

Ehrlich gesagt, damit niemand böse überrascht wird: WinZii wurde auf **einem** Rechner entwickelt — Windows 11 Enterprise, deutschsprachig, Desktop ohne Akku, ohne WLAN, ohne BitLocker, ohne OneDrive. Seit 0.4.1 kommt ein zweites Gerät dazu: ein Notebook mit Akku und WLAN, auf dem die Abnahme aus [docs/ABNAHME.md](docs/ABNAHME.md) läuft. Was dort geprüft ist, steht unten als geprüft.

| Bereich | Stand |
| --- | --- |
| **Windows 10** | Die Versionsweiche greift (51 Einträge für beide Systeme, 11 nur für Windows 11, 1 nur für Windows 10), aber es lief dort nie ein vollständiger Durchlauf. |
| **Nicht-deutsches Windows** | Alle nicht-interaktiven Prüfwerkzeuge laufen beim Release-Workflow auf einem **englischen** Windows-Server; `Test-Parsers.ps1` deckt deutsche **und** englische Wortlaute ab. Ungeprüft bleibt, was echte Windows-Werkzeuge auf einem produktiven fremdsprachigen Rechner zurückgeben (`sfc`, `DISM`, `chkdsk`, `manage-bde`). Dafür ist Punkt 13 der Abnahme da. |
| **Akku** | Auf dem Notebook geprüft: Verschleiß, Kapazität und Ladestand werden nur auf Geräten mit Akku gemessen und im Dashboard angezeigt; Desktops bleiben frei von Akkuzeilen. |
| **WLAN** | Verbindungsprüfung, Internetzugang und seit 0.5.1 auch Downloads über WLAN geprüft, ohne Kabel im Gerät: 93 MB in 32 s, eine Installation über winget mitsamt Nachprüfung, und ein Fehlschlag lässt nichts Halbfertiges liegen. |
| **BitLocker, OneDrive** | Der »nicht vorhanden«-Pfad ist geprüft und meldet sauber, auf dem Notebook zusätzlich gegen `manage-bde` gegengehalten. Ein verschlüsselter Datenträger und ein OneDrive mit Platzhaltern fehlen weiterhin. |
| **Fremder Virenscanner** | Seit 0.5.3 liest die Sicherheitskarte zuerst das Sicherheitscenter und nennt jeden eingeschalteten Scanner beim Namen — geprüft auf dem Notebook mit Malwarebytes neben Defender. Der Fall Norton oder McAfee mit **passivem** Defender ist daraus abgeleitet, nicht gesehen: Dort steht »Defender passiv« ohne Fehlwarnung. Ob der Scanner selbst WinZii anhält, weiß nur ein Gerät, auf dem er läuft. |
| **Office auf den Datenträger laden** | Der Abbruch beendet das Bereitstellungswerkzeug, **nicht** den Download: Geladen wird vom Click-to-Run-Dienst von Windows, und der macht im Hintergrund weiter. Im Abnahmelauf wuchs der Ordner nach dem Abbruch von 39 MB auf 2,5 GB. WinZii sagt das im Protokoll und nennt den Ordner zum Löschen; ein angefangener Vorrat gilt seit 0.4.1 zuverlässig als unvollständig. |
| **FAT32-Datenträger** | Seit 0.5.3 auf einer virtuellen FAT32-Platte geprüft: WinZii startet davon, das Dashboard zeigt den Hinweisbalken, und der Office-Download wird abgelehnt, **bevor** die 4-GB-Grenze zuschlägt. Ein echter FAT32-Stick fehlt weiterhin. |
| **Restesuche nach dem Deinstallieren** | Die Regeln und die ganze Kette — finden, sichern, entfernen — sind in `tools\Test-Undo.ps1` mit über hundert Prüfungen abgedeckt. Seit 0.5.1 ist sie auch gegen echte Deinstallierer gelaufen, auf einem Gerät mit 53 gewachsen installierten Programmen; der Lauf hat zwei Fehler gefunden, beide behoben (siehe [CHANGELOG](CHANGELOG.md)). Zwei Dinge gelten dauerhaft: **Gelöschte Ordner sind endgültig weg** — gesichert werden nur Registry-Schlüssel —, und die Suche ist absichtlich eng. Sie übersieht lieber einen Rest, als den Ordner eines anderen Programms anzufassen; seit 0.5.1 auch dann nicht, wenn der Hersteller selbst den Sammelordner der ganzen Familie als Installationsordner einträgt. |
| **Werkzeuge der Gerätehersteller** | Ungeprüft. Der Entwicklungsrechner ist ein Eigenbau, das Abnahme-Notebook stammt von keinem der drei Hersteller mit stiller Kommandozeile. Geprüft ist nur, was sich ohne Gerät prüfen lässt: Die winget-Kennungen im Katalog sind gegen die Quelle abgeglichen, und der Weg über »nicht auffindbar« ist der, den WinZii hier nimmt, wenn ein Pfad nicht stimmt. Ob Dell Command, der Thin Installer oder der Image Assistant mit diesen Argumenten wirklich durchlaufen, weiß nur ein Gerät, auf dem sie laufen. |
| **Update-Katalog** | Die brüchigste Stelle im ganzen Werkzeug, und das mit Absicht: Microsoft bietet für den Katalog keine Schnittstelle an, gelesen wird die Suchseite. Ändert sich ihr Aufbau, findet WinZii nichts mehr — leer ausgehen tut es dann sauber, aber es merkt es nicht. Die Suche selbst ist gelaufen, das Herunterladen und Einspielen eines Katalogtreibers nie: Auf keinem der beiden Geräte fehlt ein Treiber. |
| **Belastungstest** | Auf dem Entwicklungsrechner gelaufen, einem Desktop mit fester Kühlung: Der Takt hielt 3801 von 3801 MHz, die Plattenmessung ergab 574 MB/s schreibend und 1809 lesend, und die ungepufferte Leseschleife liefert alle Bytes. Genau der Fall, für den er gebaut ist — ein gedrosseltes Notebook — fehlt damit. Und Temperaturen meldet dieses Gerät gar nicht; der Pfad »nicht messbar« ist geprüft, der andere nicht. |
| **Windows aktivieren** | Der Schlüssel aus der Firmware wird gelesen — auf diesem Gerät ist keiner hinterlegt, geprüft ist also der leere Fall. Einen Schlüssel aus der Firmware einzutragen und zu aktivieren ist ungeprüft: Dafür bräuchte es ein Gerät, dessen Aktivierung man aufs Spiel setzen darf. |
| **Treibersicherung und Office** | Nur lesend geprüft, nie vollständig durchgeführt. |
| **Drucker zurückspielen** | In der Sandbox vollständig durchlaufen: Treiber aus dem Treiberspeicher nachziehen, Netzwerkanschluss anlegen, Drucker einrichten, beim zweiten Lauf nichts doppeln. Ungeprüft bleibt ein Drucker an echter Hardware — USB-Anschlüsse entstehen erst mit dem Gerät und werden bewusst übersprungen. |
| **WLAN zurückspielen** | Die Profildateien werden richtig gelesen und ein Fehlschlag sauber gemeldet. Ein Profil wirklich einzurichten konnte nie geprüft werden — weder der Entwicklungsrechner noch die Sandbox hat einen WLAN-Adapter. |
| **Kleine Bildschirme** | Das Fenster braucht mindestens 1000 × 560 Punkte und verkleinert sich beim Start selbst auf die Arbeitsfläche. Bei 1092 × 614 — einem 1366er-Laptop bei 125 % — ist alles geprüft: Konsole startet eingeklappt, die Seitenleiste holt den aktiven Eintrag ins Bild, nichts liegt außerhalb. Unter 1200 px Fensterbreite stehen die Karten zweispaltig — bei drei Spalten bleiben einer Karte 117 px für den Wert, und Seriennummer, IP-Adresse oder Kontoname passen dort nicht am Stück hinein. `tools\Test-Layout.ps1` misst das nach. Mit 0.5.3 auf dem Notebook selbst nachgesehen, nicht nur erzwungen: Das Fenster hält das Mindestmaß, wenn man es kleiner zieht, und der Erststart-Dialog passt hinein. |

**In der Windows Sandbox geprüft** (`tools\Start-SandboxTest.ps1`, ein frisches Windows 11 ohne winget): Start über den Launcher, echte Optimierungen anwenden und wieder zurücknehmen, Netzwerk-Diagnose, die winget-Nachinstallation, das Finden und Lesen einer Sicherung, das Anlegen eines Netzwerkdruckers samt Treiber sowie ein echter Dateiumzug mit Unterordnern — alles auf einem System, das nichts von diesem Projekt weiß. Zuletzt mit 0.5.3 auf dem Notebook, über dessen WLAN: 42 Prüfungen, kein Fehler.

Rückmeldungen von anderen Systemen sind ausdrücklich willkommen — besonders von Windows 10 und von nicht-deutschen Installationen.

---

## 🖼️ Oberfläche

Dunkles Design im haZii-Stil, deutsch oder englisch, mit mitlaufender, größenveränderbarer Live-Konsole: Jede Aktion ist sichtbar, während sie läuft. Lange Vorgänge blockieren die Oberfläche nicht.

<img src="docs/screenshot-dashboard.png" alt="Dashboard von WinZii" width="100%">

Vierzehn Seiten in fünf Gruppen, erreichbar auch über die Suche in der Kopfzeile (**Strg+K**):

```
// SYSTEM        Dashboard · Diagnose · Reparatur
// OPTIMIEREN    Optimierung · KI-Entfernung · Autostart · Bereinigung
// SOFTWARE      Programme · Office · Deinstallieren
// ÜBERNEHMEN    Daten · Zurückspielen · Treiber
// ABSCHLUSS     Protokoll
```

---

## 🛠 Aufbau

```
WinZii/
├─ Start.bat              Einstieg per Doppelklick
├─ src/
│  ├─ launcher.ps1        Administratorrechte, Downloadsperre, STA-Start
│  ├─ main.ps1            Aufbau von Fenster, Navigation und Modulen
│  ├─ modules/            Logik (Optimizer, Cleanup, Apps, Office, Diagnostics …)
│  ├─ pages/              Bedienlogik je Seite
│  ├─ xaml/               Oberfläche: Theme.xaml + eine Datei je Seite
│  └─ templates/          Vorlage für den HTML-Bericht
├─ data/                  Kataloge als JSON — hier wird erweitert
├─ assets/fonts/          JetBrains Mono und Inter (SIL OFL 1.1, siehe unten)
├─ tools/                 Prüfwerkzeuge und Release-Bauskript
├─ docs/                  Banner und Bildschirmfoto für dieses README
├─ offline/               Zwischenspeicher für Office-Pakete, Treiber und Daten
├─ logs/ backups/ reports/  Ergebnisse je Computer
```

**Technik:** PowerShell 5.1 mit WPF. Kein Kompilieren, keine Abhängigkeiten — der Code ist lesbar und lässt sich direkt anpassen. Lange Vorgänge laufen in eigenen Runspaces, damit die Oberfläche antwortet.

---

## 🔧 Erweitern

Alle Inhalte stehen in `data/` als JSON. Für neue Einträge ist keine Zeile Code nötig.

**Programm hinzufügen** (`data/apps.json`):
```json
{
  "id": "beispiel",
  "name": "Beispielprogramm",
  "category": "technik",
  "wingetId": "Hersteller.Programm",
  "description": "Wofür es gut ist.",
  "defaultChecked": false
}
```

**Optimierung hinzufügen** (`data/tweaks.json`):
```json
{
  "id": "beispiel-tweak",
  "category": "privacy",
  "level": "soft",
  "risk": "low",
  "name": "Kurzer Titel",
  "description": "Was es bewirkt und warum das sinnvoll ist.",
  "defaultChecked": true,
  "appliesTo": "all",
  "requiresReboot": false,
  "actions": [
    { "type": "registry", "path": "HKCU:\\Software\\...", "name": "Wert", "valueType": "DWord", "value": 0 }
  ]
}
```

Aktionstypen: `registry`, `service`, `scheduledTask`, `feature`, `appx`, `capability`, `command`, `powerplan`.

**Ereignis deuten** (`data/eventmap.json`): Quelle, Kennung, Titel, Erklärung und Empfehlung eintragen — die Diagnose übernimmt den Rest.

Nach jeder Änderung prüfen:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools\Test-Catalogs.ps1
```

---

## 🧪 Entwicklung

| Werkzeug | Zweck |
| --- | --- |
| `tools\Test-Smoke.ps1` | Syntax, XAML, Kataloge, Encoding und Log-Level in einem Durchlauf |
| `tools\Test-Catalogs.ps1` | Kataloge auf Pflichtfelder und Konsistenz prüfen |
| `tools\Test-Pages.ps1` | Jede Seite laden und auf Verdrahtungsfehler prüfen |
| `tools\Test-Contrast.ps1` | Schrift- und Flächenkontraste gegen WCAG 2.1 rechnen |
| `tools\Test-Dialogs.ps1` | Prüft, dass sich jeder Dialog auf allen drei Wegen schließen lässt (Escape, Klick daneben, Schließkreuz) |
| `tools\Test-Process.ps1` | Rückgabewerte externer Programme, auch im Hintergrund-Runspace |
| `tools\Test-Report.ps1` | Fremder Text im HTML-Bericht bleibt Text — Injektionsmuster in Karten und Tabellen |
| `tools\Test-Modules.ps1` | Toolbox, KI-Entfernung, Autostart, Belastungstest, Momentaufnahme, Befehlspalette, Versionsprüfung — Logik ohne Systemeingriff |
| `tools\Test-Office.ps1` | Office-Vorrat und Bereitstellungskonfiguration |
| `tools\Test-Layout.ps1` | Fährt jede Seite bei 1000×560 an und misst, ob ein Wort mitten durchbricht |
| `tools\Test-Undo.ps1` | Sicherung und Rücknahme an einem eigenen Registry-Schlüssel durchspielen. **Ändert als Administrator kurzzeitig den aktiven Energieplan** (Abschnitt 7) und stellt ihn in jedem Fall wieder her; ohne Adminrechte wird der Abschnitt übersprungen |
| `tools\Test-Language.ps1` | Sprachdateien auf gleiche Schlüssel, Platzhalter und Kulturen prüfen |
| `tools\Test-LanguageSwitch.ps1` | Startet WinZii, schaltet im Betrieb um und prüft, ob auch die gemessenen Texte mitgehen |
| `tools\Test-Parsers.ps1` | Deutungen von sfc-, pnputil-, Sicherheitscenter- und winget-Ausgaben gegen deutsche **und** englische Wortlaute |
| `tools\Invoke-Analyzer.ps1` | PSScriptAnalyzer mit Zielversion PowerShell 5.1 |
| `tools\Repair-Encoding.ps1` | UTF-8 mit BOM erzwingen (Pflicht bei PowerShell 5.1 und Umlauten) |
| `tools\New-Release.ps1` | Release-ZIP bauen und SHA256-Prüfsumme ausgeben; mit `-Release` vorher Versionsstellen und Arbeitsbaum prüfen |
| `tools\New-Icon.ps1` | Programmsymbol `assets\winzii.ico` neu zeichnen |
| `tools\WinZii.wsb` | Windows Sandbox zum gefahrlosen Ausprobieren (schreibgeschützt) |
| `tools\WinZii-Schreibend.wsb` | Dasselbe mit Schreibrecht — für Treibersicherung und Berichte. Bindet den ganzen Ordner ein, auch `backups\` mit Schlüsseln im Klartext |
| `tools\Start-SandboxTest.ps1` | Selbsttest in der Sandbox: legt eine Kopie ohne `backups\`, `logs\` und `offline\` unter `sandbox-staging\` an und öffnet `Test-Sandbox.wsb`; Bericht und Abbild landen unter `sandbox-staging\sandbox-ergebnis\` |

Die Sandbox muss einmalig freigeschaltet werden, danach ist ein Neustart nötig:

```powershell
Enable-WindowsOptionalFeature -Online -FeatureName Containers-DisposableClientVM -All
```

Alle `.ps1`- und `.xaml`-Dateien müssen **UTF-8 mit BOM** sein, sonst liest PowerShell 5.1 sie als ANSI und zerstört die Umlaute. Einzelheiten und die Prüfliste vor dem Commit stehen in [CONTRIBUTING.md](CONTRIBUTING.md).

Was sich zwischen den Fassungen geändert hat: [CHANGELOG.md](CHANGELOG.md).

---

## 📄 Lizenz

**WinZii** steht unter der MIT-Lizenz — siehe [LICENSE](LICENSE).

**Die mitgelieferten Schriften nicht.** [Inter](https://github.com/rsms/inter) und [JetBrains Mono](https://github.com/JetBrains/JetBrainsMono) unter `assets/fonts/` stehen unter der **SIL Open Font License 1.1**; die Lizenztexte liegen als `OFL-Inter.txt` und `OFL-JetBrainsMono.txt` daneben.

Die Techniken zur KI-Entfernung orientieren sich an [zoicware/RemoveWindowsAI](https://github.com/zoicware/RemoveWindowsAI), der Aufbau als portables Werkzeug an [Chris Titus WinUtil](https://github.com/christitustech/winutil).

---

<div align="center">

Gebaut von haZii · `// code:` [**haZii.org**](https://hazii.org)

</div>
