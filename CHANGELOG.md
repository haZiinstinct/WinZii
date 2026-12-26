# Änderungen

Alle nennenswerten Änderungen an WinZii. Die Fassungen folgen
[Semantic Versioning](https://semver.org/lang/de/).

## [Unveröffentlicht]

## [0.8.2] — 2026-12-26

### Geändert

- WinZii verweist überall auf die neue Adresse **hazii.de**: im Programm, im
  Bericht und in den Dokumenten.

### Entfernt

- Letzte Reste des Programme-Vorrats, der mit 0.8.0 entfallen ist: die
  Ausstellerlisten im Programmkatalog und die zugehörige Prüfung. Programme
  installiert WinZii immer online über winget. Der Office-Vorrat bleibt, er
  funktioniert ohne Internet.

## [0.8.1] — 2026-11-30

### Neu

- **Akku-Check für Laptops wieder an Bord — und erweitert:** Das Dashboard
  zeigt auf Laptops automatisch Akkuverschleiß (mit Balken und aktueller vs.
  Auslegungskapazität in Wh), Ladestand samt Betriebsart (lädt / Akkubetrieb /
  Netzbetrieb / voll) sowie die Ladezyklen (`BatteryCycleCount` bzw.
  Fallback über `powercfg /batteryreport`). Desktops ohne Akku bleiben
  vollständig unberührt. Ab 40 % Verschleiß erscheint ein Hinweis auf dem
  Dashboard; auf der Diagnose-Seite öffnet **»Akkubericht«** per 1-Klick den
  ausführlichen Windows-Akkubericht.
- **Energie-Effizienzbericht (`powercfg /energy`, 60 s)** direkt auf der
  Diagnose-Seite neben dem Akkubericht — erkennt Stromfresser und Treiber,
  die den Standby blockieren.
- **Neue 1-Klick-Reparaturen & Komfortfunktionen:**
  - **DNS-over-HTTPS (DoH):** Beim Wechsel auf Cloudflare, Quad9 oder Google
    aktiviert WinZii unter Windows 11 automatisch verschlüsseltes DoH (mit
    sicherem UDP-Fallback).
  - **Store-Cache zurücksetzen** (`Reset-WzStoreCache`, still ohne Store-Pop-up)
    und **Icon-Cache neu aufbauen** (`Repair-WzIconCache`) in der Reparatur.
  - **In UEFI / BIOS neu starten** (`shutdown /r /fw`) in der Reparatur sowie
    klickbarer **Neustart-Hinweis** direkt im Dashboard bei ausstehendem Reboot.
  - **UEFI-Schlüssel-Erkennung** direkt in der Dashboard-Sicherheitskarte.
- **Fünf neue Optimierungen** (jetzt 53 in Optimierung, 63 gesamt): Lange
  Dateipfade > 260 Zeichen (`perf-long-paths`), Windows-11-Taskleiste
  linksbündig (`perf-win11-taskbar-left`), Mausbeschleunigung abschalten
  (`perf-mouse-accel-off`), NumLock beim Start (`perf-numlock-boot`),
  versteckte Dateien im Explorer anzeigen (`perf-show-hidden`).
- **Vier neue Bereinigungsziele** (jetzt 21): DirectX-/NVIDIA-/AMD-Shader-Cache
  sowie Browser-Caches für Vivaldi, Opera / Opera GX und LibreWolf.
- **Sechzehn geprüfte Programme in `apps.json` ergänzt** (jetzt 76): PDF24
  Creator, Bitwarden, LocalSend, NanaZip, LibreWolf, Vivaldi, CPU-Z, GPU-Z,
  Display Driver Uninstaller (DDU), UniGetUI, Hasleo Backup Suite, Visual C++
  2015–2022 (x86), DirectX End-User Runtime, Greenshot, Discord und Spotify.

### Geändert

- **Navigation und Seiten klar nach Techniker-Ablauf neu sortiert:**
  - `Diagnose` ist jetzt zu 100 % reine Bestandsaufnahme (Nur-Lesen); `sfc`,
    `DISM` und `chkdsk` sitzen gebündelt auf der **Reparatur**-Seite direkt
    unter `// SYSTEM` (`Dashboard · Diagnose · Reparatur`).
  - **Bloatware-Entfernung** zieht aus `Reparatur` auf **Deinstallieren**
    (Software-Entfernung an einem Ort) und bekommt den 1-Klick-Chip
    **»sichere wählen«** für unstrittige Pakete.
  - Auf **Programme** sitzt die Suche jetzt direkt über dem Katalog (die
    Upgrade-Karte steht sauber darüber); im **Dashboard** kamen Schnellzugriffe
    für *Reparatur* und *Programme* hinzu.
  - In `tweaks.json` stehen empfohlene, risikoarme Tweaks jetzt in jeder
    Kategorie ganz oben, optionale und risikoreichere darunter.

## [0.8.0] — 2026-11-27

Schlank, schnell, telemetriefrei — und jeder Handgriff sitzt. WinZii 0.8.0
baut die Optimierungs- und Datenschutz-Eingriffe stark aus, entfernt unnötigen
Ballast sowie alle manuellen Eingabemasken, rüstet Live-Ausgabe, Filter,
Sortierung und 1-Klick-Voreinstellungen nach und bündelt sämtliche Korrekturen
aus dem Full-Stack-Audit (`docs/AUDIT-2026-10.md`).

### Neu

- **Elf neue, auf Windows 10 und 11 zuverlässige Optimierungen** (jetzt 48 in
  »Optimierung«, 58 gesamt inkl. KI-Entfernung): Hintergrund-Apps sperren
  (`perf-bg-apps-off`), unnötige Telemetrie-/Diagnosedienste schlank stellen
  (`perf-services-lean`), Explorer von Werbe-/Empfehlungselementen befreien
  (`perf-explorer-clean`), klassisches Windows-11-Kontextmenü
  (`perf-win11-contextmenu`), Task-Beenden in der Taskleiste
  (`perf-win11-endtask`), Ruhezustand abschalten (`perf-hibernation-off`),
  Delivery-Optimization-Upload sperren (`tele-delivery-opt`),
  Edge-Hintergrundprozesse & Bloat bremsen (`tele-edge-bloat`),
  Office-Telemetrie abschalten (`tele-office-off`), Cloud-Zwischenablage aus
  (`priv-clipboard-cloud`), globale Standortdienste aus (`priv-location-off`).
- **Optimierung mit 1-Klick-Voreinstellungen, Live-Suche und Explorer-Neustart:**
  Chips für **Empfohlen**, **Maximal schlank** und **Nur Telemetrie**,
  Sofortfilter nach Name/Beschreibung, Schalter **Nur offene** sowie direkter
  Knopf zum Neustart des Windows-Explorers, damit UI-Änderungen sofort greifen.
- **Sofort wirksame Systembenachrichtigung:** Nach Optimierungen und nach der
  Rücknahme sendet WinZii `WM_SETTINGCHANGE` und `SHChangeNotify`, sodass
  Shell-, Explorer- und Anzeigeänderungen unmittelbar ankommen.
- **Echte Live-Konsole:** `Invoke-WzProcess` streamt Ausgaben mit `-LogOutput`
  zeilenweise live in die Konsole (genutzt u. a. von DISM und chkdsk). Dazu
  ein **Kopieren**-Knopf in der Konsolenleiste und ein ziehbarer
  `GridSplitter` zum Anpassen der Konsolenhöhe.
- **Befehlspalette (`Strg+K`) direkt in der Kopfzeile:** Klickbare Suchpille
  im Header, neues dunkles Karten-Design mit Titel/Detail, Mehrwortsuche,
  Tastaturnavigation mit automatischem Mitscrollen und Start per Einzelklick.
- **Deinstallieren mit Sortierung, Sofortsuche und »Alle anzeigen«:**
  Sortierbar nach Name, Größe oder Datum, blitzschnelles Filtern auf der
  gepufferten Liste und aufhebbare 40-Einträge-Grenze.
- **Programme mit Live-Suche** über alle 60 Katalogeinträge.
- **Reparatur mit 1-Klick-Automatik:** Nach der Netzwerk-Diagnose erscheint
  direkt der passende Beheben-Knopf (IP erneuern, DNS leeren, Netzwerk
  zurücksetzen oder Zeitabgleich). Zusätzlich wurden **Automatischer
  Zeitabgleich** und **Windows-Aktivierung aus der UEFI-Firmware** als
  1-Klick-Aktionen (ohne Tippen) in die Reparatur übernommen.
- **Erweiterte Kataloge:** Brave-Browser-Cache in `cleanup.json`, Microsoft
  Teams (`MSTeams*`) und die aktuelle Xbox-App (`Microsoft.GamingApp*`) in
  `bloatware.json`.
- **Dashboard-Komfort:** Klickbares Update-Hinweisbanner bei neuer GitHub-Version
  (samt Amber-Kennung in der Seitenleiste) sowie Momentaufnahme-Diff mit echten
  Tweak-Namen und 1-Klick-Knopf **»Im Optimierer markieren«**.

### Geändert

- **Acht bestehende Optimierungen deutlich gehärtet**, damit wirklich alle
  Windows-10-/11-Pfade greifen: GameDVR (`AppCaptureEnabled`), Animationen
  (`TaskbarAnimations`, `ListviewAlphaSelect`), CEIP-Aufgaben (7 Aufgaben),
  Fehlerberichterstattung (`WerSvc`, `QueueReporting`), Tipps/Werbung/stille
  App-Installationen (`priv-tailored-experiences` um 12 Schlüssel erweitert,
  inkl. `ScoobeSystemSettingEnabled` und `ShowSyncProviderNotifications`),
  Websuche (`IsDynamicSearchBoxEnabled`), KI-Apps (`DisableGenerativeErase`)
  und Edge-Copilot (`DiscoverPageContextEnabled`, `CopilotCDPPageContext`).
- **Protokoll-Seite vollautomatisch verschlankt:** Kein manuelles Ausfüllen
  von Techniker-, Kunden- oder Auftragsfeldern mehr — Fokus auf
  Sitzungskennzahlen, Verlauf sowie HTML- und Text-Export mit sauberem
  Druck-CSS (`@page`, Hellmodus-Kontrast).
- **Schnellerer Dateiumzug:** `robocopy` kopiert mehrfädig (`/MT:8`),
  OneDrive-Hydrierung nutzt kooperativen Abbruch.
- **Offline-Vorrat auf Office fokussiert:** `offline\` dient ausschließlich dem
  vollständig offline nutzbaren Office-Paket und Katalogtreibern.
- **Release-Workflow (`release.yml`)** prüft zusätzlich `Test-Modules`,
  `Test-Office` und `Test-Contrast`.

### Entfernt

- **Akku-Verschleiß und Akkubericht** aus Dashboard und Diagnose entfernt.
- **Seite »Updates«** (`Updates.xaml`, `Updates.ps1`, `WindowsUpdate.ps1`,
  `data\updatecodes.json`) entfernt.
- **Seite »Einrichten« und alle manuellen Eingabefelder** (`Setup.xaml`,
  `Setup.ps1`, `Setup.ps1`-Modul, manuelles Produktschlüsselfeld auf der
  Office-Seite) entfernt; vollautomatische Funktionen (Zeitabgleich,
  UEFI-Aktivierung) leben in der Reparatur weiter.
- **Apps-Offline-Vorrat** (inkl. `tools\Get-VaultSigners.ps1`) entfernt, da
  winget ohnehin Internet verlangt.
- **Übergabeblatt, Briefkopf/Logo, Inventar-CSV/JSON, PDF-Umwandlung und
  Berichtsarchiv** aus Protokoll und `Report.ps1` entfernt.
- **Unzuverlässige Tweaks entfernt:** `perf-power-profile` (herstellerabhängig
  versteckte Powercfg-Richtlinien) und `perf-update-manual`.

### Geprüft

- **Full-Stack-Audit** über den gesamten Baum: `docs/AUDIT-2026-10.md`
  (Befunde mit Datei, Zeile und Szenario) und `docs/AUDIT-2026-10-AUFGABEN.md`
  (Abhakliste in fünf Stufen). Zwei kritische Befunde: Die Rücknahme ignoriert
  den Testmodus, und rekursives Löschen folgt Junctions ins lebende Profil.

### Behoben

- **Rücknahme im Testmodus** setzte Registry, Dienste und Energieplan real
  zurück. Jetzt wird nur protokolliert, was zurückginge (Audit K1).
- **Löschen und Größenmessung folgen keiner Junction mehr.** Bereinigung
  (inkl. Papierkorb), Programmreste und Office-Restordner entfernen Junctions
  und Links nur als Verweis, egal auf welchem Build von PowerShell 5.1 (Audit K2).
- **Systemerkennung repariert:** `Get-WzGraphicsInfo` verarbeitet jetzt
  `REG_BINARY`-VRAM-Werte korrekt ohne Absturz und schützt vor 0-Hz-Anzeigen;
  `ConvertFrom-WzAvProductState` wertet abgelaufene Scanner (`0x3000`) nicht
  mehr als aktiv; BitLocker fragt WMI nur noch einmal ab; `Unspecified`-SSD-Medien
  lösen keine falsche HDD-Empfehlung mehr aus.
- **Optimierung & Rücknahme noch genauer:** Unterstützt `(Default)`-Werte,
  räumt beim Anwenden neu angelegte leere Elternschlüssel wieder auf, bietet
  Registry-Fallback für geschützte Dienste, weist bei `RunAsPPL=1` auf die
  UEFI-Sperre hin und meldet fehlgeschlagene bzw. nicht zutreffende Einträge
  sauber getrennt (Audit M1, M2, M6).
- **KI-Entfernung aktualisiert ihren Status** nach einem Eingriff jetzt
  sofort neu statt veraltete Scan-Werte anzuzeigen.
- **winget-Upgrades mit Umlauten:** `Invoke-WzProcess` unterstützt jetzt
  `-OutputEncoding` (`UTF-8` für `winget upgrade`).
- **Oberfläche & Fensterverhalten:** Maximieren-Knopf wechselt zuverlässig
  zwischen Maximieren/Wiederherstellen samt 7-px-Randausgleich im
  rahmenlosen Fenster; gefährliche Bestätigungsdialoge legen »OK« nicht mehr
  auf die Eingabetaste; Testmodus-Schalter aktualisiert Dashboard-Hinweise
  sofort; Office-Prüfungen blockieren den UI-Thread nicht mehr; Autostart
  dimmt deaktivierte Einträge sofort und löst `.lnk`-Ziele samt Herausgeber
  auf; Treiber sortieren fehlende Daten nicht mehr vor alte Treiber und nutzen
  zwischengespeicherte `.cab`-Pakete wieder; aktive Aufgaben werden beim
  Fensterschließen sauber abgebrochen.
- **Firefox-Lesezeichen & Netzlaufwerke:** `.jsonlz4`-Export benennt Profile
  eindeutig und spielt in `bookmarkbackups` zurück; `Get-WzMappedDrives` liest
  auch `HKCU:\Network` des angemeldeten Anwenders.
- **Dateiumzug brach bei einem robocopy-Fehler ab,** statt ihn zu melden;
  Test-Smoke prüft jetzt alle Log-Level (Audit H8).
- **Katalogtreiber erschienen als Treibersicherung »katalog«.** Sie liegen
  jetzt unter `offline\katalogtreiber` (Audit H5).
- **Testmodus-Schalter ist während eines Vorgangs gesperrt,** auch über
  Strg+K (Audit H1).
- **Restesuche lässt geteilte Namen aus.** Nach dem Entfernen einer
  Python-Version wurde »Python« samt aller anderen Versionen als Rest
  angeboten. Funde in AppData sind als Benutzerdaten gekennzeichnet (H2).
- **Kein Eingriff ohne beschreibbaren Datenträger.** Auf einem
  schreibgeschützten Stick wurde alles angewendet, nur die Sicherung fehlte (H3).
- **Defender-Netzwerkschutz nicht mehr vorausgewählt**, alle
  Defender-Einträge nennen die Sperre in der Windows-Sicherheit (M4).
- **Autostart zeigt den Startordner des angemeldeten Anwenders,** auch wenn
  er umgeleitet ist, samt versteckter Dateien (M5).
- **Bereinigung überspringt den Zwischenspeicher eines laufenden Browsers**
  und meldet einen nicht geleerten Papierkorb als Fehler (M7).
- **winget-Rückgabewerte aus der Quelle neu abgeleitet.** Eine fehlende
  Abhängigkeit zählte als »installiert, Neustart nötig«, der normale
  MSI-Neustartfall als Fehlschlag. Jeder Code trägt jetzt Hex-Wert und
  Symbol aus winget-cli (H4).
- **Signaturprüfung:** Das Office-Bereitstellungswerkzeug braucht eine
  gültige Microsoft-Signatur (M8).
- **Treiber:** Download-Adressen aus dem Katalog nur über HTTPS von
  Microsoft (M9), pnputil-Rückgabe 3010 zählt als Erfolg mit Neustart
  (M10), OEM-Werkzeuge gelten nach der Installation nicht mehr als
  fehlgeschlagen (M16).
- **Office:** Der Vorrat kennt seine Bitness (M12), Installieren und
  Entfernen sind nicht mehr scheinbar abbrechbar, Downloads wirklich (M13),
  der Wiederherstellungspunkt friert das Fenster nicht mehr ein (M17),
  Fehlerdialoge zeigen Fehlschläge beim Vorabladen klar an, und
  `O365HomePremRetail` sowie `Home2024` werden erkannt.
- **Leere Ergebnislisten bleiben leer** (Katalogsuche zeigte »1 Treffer«),
  und »beschäftigt« bleibt nach einem Fehler nicht mehr hängen (M15, M28).
- **Dateiumzug lässt sich abbrechen,** ohne robocopy hart abzuschießen;
  hängt es, greift nach 15 Sekunden der harte Halt (H9).
- **Sicherung liest die Ordner des angemeldeten Anwenders,** nicht die des
  Technikerkontos, mit dem WinZii eleviert läuft (H10).
- **HTML-Bericht:** Fremder Text — SSIDs, Druckernamen, Programmnamen —
  bleibt Text und wird nie zu HTML oder CSS-Klasse (M20, M21).
- **Netzlaufwerke und Drucker** werden im Kontext des angemeldeten
  Anwenders zurückgespielt, sonst sieht er sie nicht (M24); geplante
  Hilfsaufgaben werden bei Timeout sauber beendet. Die Suche nach
  Benutzerdaten folgt keiner Junction (M25), WLAN-Schlüssel liegen nach dem
  Einspielen nicht mehr im Klartext herum (M26), der Belastungstest hört auf
  den Abbruch (M27).
- **Diagnose:** Ereignisdeutung nach Quelle und Kennung exakt, Absturzabbilder
  und chkdsk-Ergebnisse vollständig, sfc/DISM/chkdsk werden im Sitzungsprotokoll
  erfasst, alle Befunde sprachneutral.
- **Oberfläche & Zweisprachigkeit:** Häkchen und Suchergebnisse werden nach
  einem Vorgang zurückgesetzt (H11), Schließen während eines Vorgangs fragt
  nach (H12), unbekannte Systemsprache fällt auf Englisch zurück (M31),
  Protokoll und Einstellungen schreiben atomar, Protokolle älter als 90 Tage
  werden aufgeräumt, Farben kommen aus dem Theme, Bildschirmleser bekommen
  Namen, und verbleibende hartcodierte deutsche Sprach-Lecks in Modulen und
  Seiten wurden vollständig lokalisiert.
- **Herstellerwerkzeuge:** Lenovo Thin Installer nimmt keine Pakete mehr, die
  den PC selbst neu starten (H7). Rückgabewerte werden nach Herstellerdoku
  gedeutet (M11).
- **winget-Nachinstallation auf LTSC** gibt der Bereitstellung für alle
  Konten die Abhängigkeiten mit (M19).
- **Belastungstest misst den Ist-Takt.** Der bisherige Wert stand fest in
  der Firmware; eine Drosselung war daran nie zu sehen.
- **Papierkorb:** Unter einem Technikerkonto wird der des Kunden gemessen und
  geleert, nicht der eigene.
- **0-Einträge-Aktionen** müllen das Sitzungsprotokoll bei Bereinigung,
  Bloatware und Datenexport nicht mehr mit leeren Einträgen zu.

### Sicherheit

- **LSA-Schutz** setzt die Variante ohne UEFI-Sperre (`RunAsPPL=2`, ab
  Windows 11 22H2). Die bisherige ließ sich auf Geräten mit Secure Boot über
  die Rücknahme nicht aufheben (M3).

### Entwicklung

- **Release über Tag** (`release.yml`): `New-Release.ps1 -Release` prüft
  vorher Arbeitsbaum, Versionsstellen und CHANGELOG; Actions per Commit-Hash
  festgenagelt, Analyzer-Warnungen brechen den Lauf ab (H13, M32, M33, M34, M40).
- **Prüfwerkzeuge werten Rückgabewerte aus,** nicht nur Wortlaute;
  Test-Pages sieht Protokollfehler, Test-Undo räumt immer auf (M30, M36).
- **Neu: `Test-Modules.ps1` und `Test-Report.ps1`** — funktionale Prüfung
  für Kernmodule und HTML-Maskierung.
- **Kodierung:** JSON, Markdown und HTML ohne BOM, Test-Smoke prüft beide
  Richtungen (M37).
- **Sandbox-Test bindet nur eine Kopie ein** (`tools\Start-SandboxTest.ps1`),
  nicht den Arbeitsordner mit `backups\` (M39).

## [0.7.0] — 2026-09-20

Die Fassung, die den Techniker im Werkzeug behält. Bisher gab es sechs
Schritte, für die er WinZii zwangsläufig verlassen musste — vom Rechnernamen
bis zur Treiberbeschaffung. Diese Lücke ist geschlossen.

Was ausdrücklich **nicht** dazugehört: ein unbeaufsichtigter Durchlauf. Jeder
Eingriff wird weiterhin einzeln angekündigt und einzeln bestätigt, und keiner
startet den Rechner von selbst neu.

### Neu

- **Seite »Einrichten«.** Was nach einer Neuinstallation als Erstes ansteht,
  lief bisher außerhalb des Werkzeugs: Rechnername, lokales Konto, Zeitzone,
  Zeitabgleich, Zahlenformat, Tastaturlayout, Windows-Aktivierung samt dem
  Schlüssel aus der Firmware, Netzwerkdrucker. Jeder Schritt steht jetzt im
  Protokoll und im Übergabeblatt.

  Drei Entscheidungen darin: Gruppen werden über ihre SID angesprochen, nicht
  über den Namen — »Administratoren« heißt auf einem englischen Windows
  anders. Das Kennwort eines neuen Kontos bleibt ein SecureString und wird
  nirgends abgelegt. Und die Standardprogramme setzt WinZii **nicht**, sondern
  öffnet die Einstellungsseite: Windows sichert die Zuordnung seit Windows 10
  mit einer Prüfsumme ab und dreht sie von außen gesetzt still zurück.

  In einer Domäne bleibt das Umbenennen gesperrt — das Computerkonto im
  Verzeichnis bliebe auf dem alten Namen zurück.

- **Installierte Programme aktualisieren.** Die Programme-Seite misst beim
  Öffnen mit, was veraltet ist, und bringt es auf Wunsch auf den neuesten
  Stand. Auf einem gewachsenen Kundengerät ist das die wertvollere Hälfte der
  Seite: Dort fehlt selten etwas, dort ist der PDF-Betrachter drei Jahre alt.

  Die Liste kommt aus der Tabellenausgabe von winget, für die es keine
  maschinenlesbare Form gibt. Der Parser vergleicht deshalb nicht gegen
  »Verfügbar« oder »Available«, sondern misst die Spaltengrenzen aus der
  Kopfzeile. Pakete, deren installierte Fassung winget nicht lesen kann,
  bleiben außen vor — dort wäre die Aktualisierung ein Blindflug.

- **Treiber beschaffen.** Bisher konnte WinZii Treiber sichern und
  zurückspielen, aber nie welche besorgen. Neu ist ein Stufenmodell, das die
  vier möglichen Wege mit ihrer jeweiligen Verlässlichkeit benennt, statt einen
  davon als »automatische Treibersuche« zu verkaufen — die gibt es nicht, kein
  Hersteller bietet dafür eine Schnittstelle an.

  Der Gewinn liegt in Stufe drei: Dell, Lenovo und HP haben eine stille
  Kommandozeile, die für genau dieses Modell sucht. Der neue Katalog
  `data\oemtools.json` führt sie mit Erkennungsmuster, winget-Kennung und
  Pfadkandidaten; alle Kennungen sind gegen die Quelle »winget« geprüft. Die
  Pfade sind eine Liste, kein fester Wert — die Hersteller verschieben ihre
  Werkzeuge zwischen den Fassungen.

  Stufe vier ist der Microsoft Update-Katalog, und nur für Geräte mit
  Fehlercode 28: die gelben Ausrufezeichen ganz ohne Treiber. Der Katalog hat
  keine Schnittstelle und wird gelesen wie eine Webseite — das ist die
  brüchigste Stelle in WinZii und steht so im Hinweistext. Welcher Treffer
  passt, entscheidet der Techniker; nichts wird von selbst genommen.

- **Belastungstest.** Ein PC, der im Leerlauf sauber aussieht, sagt nichts
  darüber, wie er unter Last läuft — und genau das ist die Frage, die nach der
  Übergabe zurückkommt. Gemessen werden Rechenwerk, Arbeitsspeicher und
  Datenträger.

  Der Prozessortest sucht nicht Leistung, sondern Drosselung: Fällt der Takt
  unter siebzig Prozent des Grundtakts, ist die Kühlung am Ende. Der
  Speichertest vergleicht gegen ein kleines Referenzmuster statt gegen eine
  Kopie — die läge im selben Speicher und trüge denselben Fehler. Die
  Plattenmessung geht in beiden Richtungen am Zwischenspeicher vorbei, sonst
  misst man den Arbeitsspeicher.

  Was die Prüfung **nicht** kann, steht als eigene Zeile in der Karte: Sie
  prüft nur, was Windows im Betrieb hergibt. Ein Fehler ist ein sicherer
  Befund, kein Fehler ist keine Entwarnung. Daneben liegt der Knopf zur
  Windows-Speicherdiagnose, die den ganzen Speicher prüft.

- **Sieben Sicherheitseingriffe**, jetzt fünfzehn statt acht unter
  »Sicherheit«. Vorausgewählt sind drei, weil sie nichts kaputtmachen können:
  SmartScreen, Netzwerkschutz und das Blockieren von Office-Makros aus dem
  Internet — Letzteres der wirksamste einzelne Eintrag im Katalog.

  Vier sind es ausdrücklich nicht: Der Cloud-Schutz schickt Proben an
  Microsoft. Der überwachte Ordnerzugriff sperrt Sicherungsprogramme mit aus.
  Der abgeschaltete Script Host legt Anmeldeskripte lahm. Der Schutz der
  Anmeldedaten im Speicher kann Fingerabdruckleser ausfallen lassen. Alle vier
  nennen den Preis vor dem Nutzen.

- **Seit dem letzten Besuch.** Ein Kundengerät steht selten nur einmal auf dem
  Tisch. Das Dashboard kann sich den Zustand merken — Programme, Autostart,
  greifende Optimierungen, freier Platz — und beim nächsten Mal vergleichen.
  Die wertvollste Zeile ist dabei nicht »neu installiert«, sondern
  **»zurückgedreht«**: Funktionsupdates stellen Telemetrie- und
  Datenschutzeinstellungen still wieder her, und im Protokoll des letzten
  Besuchs steht das Gegenteil. Die Momentaufnahme liegt beim Stick, nicht
  beim Kunden.

- **Gemerkte Auswahl der Optimierungen.** Wer achtundvierzig Einträge einmal
  durchgegangen ist, will das beim nächsten Kunden nicht wiederholen. Die
  Auswahl liegt in `einstellungen.json` und reist mit dem Stick.
- **Übergabeblatt als PDF**, gedruckt über den Edge, der auf jedem Windows 10
  und 11 liegt. Ein HTML gibt man einem Kunden nicht in die Hand.

- **Abschnitt »Zustand geprüft«** im Übergabeblatt: die Startzeit aus dem
  Leistungsprotokoll und das Ergebnis des Belastungstests. Ist keiner gelaufen,
  sagt das Blatt das ausdrücklich.

- **Inventar als CSV und JSON.** Die HTML-Berichte sind für Menschen, das hier
  ist für die eigene Kundendatei: eine Zeile je Gerät, Semikolon getrennt und
  mit BOM, damit Excel sie ohne Rückfrage öffnet.

- **Alles packen.** Alle Berichte dieses PCs in einem Archiv — ausdrücklich
  ohne die Sicherungen: Dort stehen WLAN- und BitLocker-Schlüssel im Klartext,
  und ein Archiv wird nebenbei weitergereicht.

- **Suche über alles mit Strg+K.** Sechzehn Seiten sind zu viele, um jede
  Funktion aus dem Gedächtnis zu finden. Wer »drucker« tippt, landet auf der
  Reparaturseite, ohne zu wissen, dass die Warteschlange dort liegt — jede
  Seite trägt dafür ihre Stichwörter.

- **Fortschritt auf dem Taskleistensymbol.** Wer während einer Treibersicherung
  etwas anderes macht, sieht sonst erst beim Zurückwechseln, ob WinZii noch
  läuft.

### Geändert

- **Die Suche nach veralteten Programmen läuft nicht von selbst.** Sie war
  zuerst so gebaut, dass sie beim Öffnen der Seite mitmisst — bequem, aber
  zweimal falsch: Sie fragt winget, und das geht ins Netz. Ungefragt, beim
  bloßen Öffnen einer Seite, tut WinZii das nirgends. Und sie dauert auf einem
  gewachsenen Gerät bis zu einer Minute, in der kein anderer Schritt anlaufen
  kann; wer nur ein Programm installieren wollte, stünde davor. Der Seitentest
  hat genau das gezeigt: Er blieb an der Programme-Seite hängen.

- Die Sprachdateien standen nach dem Bearbeiten mit CRLF im Arbeitsbaum,
  obwohl `.gitattributes` für JSON LF vorschreibt. Wieder angeglichen.

## [0.6.0] — 2026-09-10

### Behoben

- **Knöpfe waren im Ruhezustand nicht als Knöpfe zu erkennen.** Der Sekundärknopf — der
  mit 45 Vorkommen häufigste — stand auf durchsichtigem Grund und trug nur den
  dekorativen Rand `WzBorder`: gegen die Karte gerechnet 1,2:1. Die kleinen Knöpfe
  (»empfohlen«, »alle«, »keine«, »umschalten«, »leeren«, die Sprachwahl) hatten gar
  keinen Rand und standen in Mono-Schrift derselben Größe und Farbe neben echten
  Beschriftungen. Wer WinZii kennt, findet sie trotzdem; wer zum ersten Mal davorsitzt,
  hält sie für Text und erfährt nur durch Zufall vom Gegenteil — nämlich dann, wenn die
  Maus einmal darüberstreift. Jetzt tragen beide eine eigene Fläche und `WzBorderControl`
  als Rand, dieselbe Linie, die schon das leere Auswahlkästchen umrandet: ein Grau heißt
  in der ganzen Oberfläche »hier kann man etwas bedienen«. Dazu gibt es endlich eine
  Rückmeldung beim Drücken. Rahmenlos bleiben nur die Fensterknöpfe und das Kreuz im
  Dialog (`WzBtnChrome`) — die erklärt ihre Stelle in der Titelzeile.
  Eingabe- und Auswahlfeld hingen an derselben unsichtbaren Linie und bekommen sie
  ebenfalls. `Test-Contrast` prüft die Ränder der Bedienelemente jetzt mit: Sie waren nie
  Teil der Prüfliste, deshalb ist es jahrelang niemandem aufgefallen.
- **Anklickbar war nur das Kästchen, nicht die Zeile.** Bei den Optimierungen, den
  Programmen, den Updates, dem Deinstallieren und der Bereinigung stand der Name neben
  der Checkbox statt in ihr — in einer eigenen Gitterspalte. Zu treffen waren also 17 × 17
  Pixel; WCAG 2.2 verlangt 24, und wer 41 Optimierungen durchgeht, zielt 41-mal. Jetzt
  ist der Text der Inhalt der Checkbox: Die ganze Zeile schaltet, samt der leeren Fläche
  rechts daneben. Das löst nebenbei den Fall mit, dass ein Bildschirmleser Kästchen und
  Beschriftung nicht zusammenbrachte. Bei der Bereinigung bleibt die Größe rechts
  ausdrücklich außen vor — ein Klick auf eine Zahl, die sich beim Messen ändert, wäre
  eine Falle.
- **Karten leuchteten beim Überfahren, obwohl man sie nicht anklicken kann.** Der Stil
  `WzCard` hellte den Rand auf und legte einen cyanen Schein darunter — benutzt auf dem
  Dashboard und im Protokoll, also an genau den neun beziehungsweise drei Stellen, an
  denen nichts passiert. Das Leuchten versprach etwas, das der Klick nicht einlöste, und
  entwertete zugleich das Leuchten der Knöpfe, die wirklich reagieren. Es gibt jetzt nur
  noch einen Kartenstil, und der bleibt ruhig.
- **Mit der Tastatur war nicht zu sehen, wo man gerade steht.** Die Vorlagen setzten
  keinen eigenen Fokusrahmen, und Windows zeichnet dafür ein gepunktetes Rechteck, das
  auf `#0A0A0F` praktisch unsichtbar ist. Knöpfe, Seitenleiste, Auswahlkästchen,
  Schalter, Eingabe- und Auswahlfeld markieren den Fokus jetzt in Cyan — im Primärknopf
  dunkel, weil das auf der cyanen Fläche das Deutlichste ist.
- **Primär- und Sekundärknopf standen in einer Reihe zwei Pixel versetzt.** Der
  Primärknopf hatte keinen Rand, die Knöpfe daneben schon. Er hat jetzt einen
  durchsichtigen in derselben Stärke.
- **Das Fenster startete zu tief und stand mit dem Fuß hinter der Taskleiste.**
  `WindowStartupLocation="CenterScreen"` zentriert auf dem ganzen Bildschirm und rechnet
  die Taskleiste nicht heraus. Auf dem Abnahmegerät (1536 × 864, 48 px Taskleiste) saß
  das 796 px hohe Fenster oben bei 34 statt bei 10, und seine unteren 14 px lagen unter
  der Leiste — man musste es nach jedem Start von Hand nach oben schieben. Jetzt wird die
  Lage selbst gesetzt, mittig **in der Arbeitsfläche**.
- **Karten brechen keine Wörter mehr auseinander.** Unter 1200 px Fensterbreite stehen die
  Kartengitter zweispaltig statt dreispaltig. Bei drei Spalten blieben einer Karte auf
  einem 1366er-Laptop 117 px für den Wert — Seriennummer, IP-Adresse und Kontoname passen
  dort nicht am Stück hinein, und WPF schneidet sie mittendrin auseinander. Die Umschaltung
  greift auch beim Ziehen am Fensterrand.
  Damit ist auch die Angabe in beiden Readme-Dateien wieder wahr: Sie behauptete das seit
  0.5.0, geprüft war es nie.
- **Der Office-Lizenzname zerbrach am Mindestmaß mitten im Wort.** Erster Fund von
  `Test-Layout` auf dem Notebook: `Office21Standard2021VL_KMS_Client_AE` kommt ohne
  Leerzeichen aus Windows, WPF darf darin nirgends umbrechen, und die Spalte auf der Seite
  »Daten« hat bei 1000 × 560 nur 244 der nötigen 259 px. Ein weiches Trennzeichen nach
  jedem Unterstrich gibt WPF die Stelle; ohne Platznot bleibt es unsichtbar.

### Neu

- `tools\Test-Layout.ps1` fährt jede Seite bei erzwungener Fenstergröße an und prüft:
  Konsole eingeklappt, Klick zieht sie auf, aktiver Eintrag der Seitenleiste im Bild,
  nichts außerhalb des Fensters, Fenster mittig in der Arbeitsfläche — und ob ein Wort
  mitten durchtrennt wird. Letzteres wird nicht geschätzt, sondern mit WPFs eigenem
  Textlayout gemessen: Ein loser TextBlock je Stück, zerlegt an den Stellen, an denen WPF
  umbrechen darf. `FormattedText` liegt zwei bis vier Pixel daneben — genau die
  Größenordnung, um die es hier geht.

## [0.5.3] — 2026-09-05

Zweiter Abnahmelauf auf dem Notebook, erst ohne, dann mit Administratorrechten —
und auf dem ersten Gerät, auf dem ein fremder Virenscanner neben Defender läuft.
Fünf Funde, keiner davon auf dem Entwicklungsrechner zu sehen: Dort gibt es keinen
zweiten Scanner, dort laufen die Rechte immer mit, dort hält kein Programm eine
Abhängigkeit offen, und dort merkt niemand, was ein Prüfwerkzeug in
`einstellungen.json` hinterlässt.

### Behoben

- **Die Sicherheitskarte verschwieg den fremden Virenscanner.** Malwarebytes
  steht im Sicherheitscenter als eingeschaltet, die Karte »Virenschutz« nannte
  nur Defender. Bis hierher zählte allein `Get-MpComputerStatus` — und das
  antwortet auch neben Norton oder McAfee, dort aber mit »Echtzeitschutz AUS«,
  weil Defender passiv ist: eine Warnung im Dashboard und im Übergabeblatt für
  einen PC, der geschützt ist. Jetzt kommt zuerst das Sicherheitscenter zu Wort
  (Name und Signaturstand jedes eingeschalteten Scanners), Defender steht als
  »passiv« daneben, wenn ein anderer übernommen hat, und sein Signaturalter
  zählt nur noch, wenn Defender auch der Schutz ist. Auf Server-Windows fehlt
  der Namensraum — dann bleibt alles wie bisher.
- **Ohne Administratorrechte meldete Secure Boot »kein UEFI oder gesperrt«** —
  auf einem UEFI-Notebook. `Confirm-SecureBootUEFI` verweigert ohne Rechte den
  Zugriff, und die Karte machte daraus eine Aussage über die Hardware. Jetzt
  steht dort, dass die Rechte fehlen.
- **`tools\Test-LanguageSwitch.ps1` stellte die Sprache des Anwenders um.** Das
  Werkzeug schaltete im Programm auf Englisch, ohne `-NoSave` — »en« landete in
  `einstellungen.json`, und der nächste echte Start auf einem deutschen Gerät
  kam auf Englisch hoch. Ein Prüfwerkzeug darf nichts hinterlassen, was der
  Anwender sieht.
- **Die winget-Nachinstallation meldete einen Error und danach Erfolg.** Ist
  eine Abhängigkeit schon da und gerade in Benutzung — auf dem Notebook hielten
  `dllhost` und Fotos die VCLibs offen —, antwortet `Add-AppxPackage` mit
  `0x80073D02`. Das stand als Error im Protokoll, drei Zeilen vor »winget ist
  einsatzbereit«. Jetzt heißt es »ist gerade in Benutzung — die vorhandene
  Fassung bleibt«, als Hinweis.
- **»Bereitstellung für alle Benutzer nicht möglich: Zugriff verweigert«** —
  trotz Administratorrechten, und ohne ein Wort dazu, warum. Der Grund stand nur
  in `dism.log`: Der Bereitstellungsdienst kommt nicht an seinen Schlüssel unter
  `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx`; auf dem Notebook haben
  Administratoren dort nur Leserecht. WinZii nennt jetzt Schlüssel und
  Protokolldatei und sagt dazu, dass das angemeldete Konto winget trotzdem hat.

### Geprüft

- Der kleine Bildschirm auf dem Notebook selbst, nicht nur erzwungen: Konsole
  startet eingeklappt, der Klick zieht sie auf, das Fenster hält das Mindestmaß
  1000×560, wenn man es kleiner zieht, der Erststart-Dialog passt bei 1092×614
  ins Fenster, kein Wort bricht in einer Karte.
- Der Start ohne Rechte: Der Hinweis aus 0.5.2 steht als dritte und vierte
  Protokollzeile, auf Deutsch wie auf Englisch.
- Die Updates-Seite auf einem Gerät, dem Windows Update vier Intel-Treiber von
  2017 und 2019 anbietet — genau der Fall, vor dem sie warnt: alle vier als
  Treiber erkannt, keiner vorausgewählt.
- `tools\Test-Parsers.ps1` deutet jetzt auch die Zustände des Sicherheitscenters;
  die beiden ersten Werte sind die echten vom Notebook — und die beiden
  Meldungen der winget-Nachinstallation von oben.
- FAT32, auf einer virtuellen Platte: WinZii startet daraus, das Dashboard
  zeigt den Hinweisbalken, der Office-Download wird vorher abgelehnt, in beiden
  Sprachen.
- Die winget-Nachinstallation ohne Zwischenspeicher, über WLAN: 300 MB in
  40 s, winget antwortet danach im selben und in einem neuen Prozess.
- Der Sandbox-Lauf über das WLAN des Notebooks, nach Einschalten des Features:
  42 Prüfungen, kein Fehler, 2,3 Minuten — winget von null nachinstalliert,
  samt Bereitstellung für alle Benutzer, die auf dem Host selbst am
  `Appx`-Schlüssel scheitert. Nur der Drucker bleibt »nur berichtet«.

## [0.5.2] — 2026-09-01

Die Oberfläche war seit 0.4.0 zweisprachig, alles andere nicht. Diese Fassung
zieht den Rest nach — und hat dabei drei Fehlerklassen aufgedeckt, die im
Quelltext nicht zu sehen waren.

### Neu

- **Windows-Updates** als eigene Seite. Ausstehende Updates anzeigen und
  einspielen, über die COM-Schnittstelle von Windows — kein Modul
  nachzuinstallieren. Treiber stehen unten und sind **nie vorausgewählt**:
  Windows Update bietet dort gern ältere Herstellerstände an, die einen
  neueren Treiber überschreiben. Eingespielt wird eines nach dem anderen,
  damit im Protokoll steht, wo es hängt. Neu gestartet wird nie von selbst.
  Dreizehn Fehlercodes stehen als Klartext im Katalog, mit dem nächsten
  Schritt statt einer Hexzahl.
- **Briefkopf für das Übergabeblatt.** Firma, Name, Telefon, E-Mail und ein
  Logo werden einmal eingetragen und gemerkt. Das Logo wird in den Bericht
  hineingeschrieben, nicht verlinkt — Berichte werden weitergereicht, und
  dann ist der Stick weg. Das Technikerfeld ist aus dem Auftragsformular
  verschwunden; es gehört in den Briefkopf.
- **Versionshinweis beim Start.** Fragt genau einmal um Erlaubnis, weil
  WinZii auf fremden Rechnern läuft und eine Verbindung nach draußen dort
  nichts zu suchen hat, solange sie niemand angeordnet hat.
- **Auffangnetz für die Oberfläche.** Fehler in Klick-Handlern verschwanden
  bisher spurlos: kein Protokolleintrag, kein Dialog, das Fenster lief
  weiter — und der Techniker hielt den Schritt für erledigt. Jetzt werden sie
  protokolliert und gezeigt.
- **Prüfung bei jedem Push** (`.github/workflows/pruefung.yml`): alle zehn
  Werkzeuge und ein echter Start der Oberfläche in beiden Sprachen, auf einem
  **englischen** Windows-Server. Beim allerersten Lauf hat sie zwei Fehler
  gefunden, die auf dem Entwicklungsrechner nie auftraten.
- **Test-LanguageSwitch** als zehntes Prüfwerkzeug: startet WinZii, schaltet
  mitten in der Sitzung um und sieht nach, ob auch die gemessenen Statustexte
  mitgehen.

### Geändert

- **Vollständig zweisprachig.** Berichte, Übergabeblatt, Sitzungsprotokoll,
  Kataloge, Dialoge, der Launcher und der Kopf der `session.log` — 1900
  Schlüssel in beiden Sprachen. Zahlen und Datumsangaben folgen der Kultur der
  gewählten Sprache, die Berichtsvorlage trägt das passende `lang`-Attribut.
- **Fehlende Administratorrechte werden gemeldet.** Wer die Rechteabfrage
  wegklickt, bekam bisher ein Programm, das so tut, als wäre alles in Ordnung.

### Behoben

- **Drei Textvergleiche gegen deutsche Wörter**, die auf Englisch stumm falsch
  entschieden hätten: der Datenträgerzustand (zweimal) und die
  BitLocker-Erkennung im Übergabeblatt.
- **Der Sprachwächter war selbst kaputt.** Sein Muster für `-Title`,
  `-Message` und `-Summary` lautete `"\\s+"` — in PowerShell ein echter
  Backslash gefolgt von `s`, das konnte nie treffen. Geprüft wurde ausserdem
  nur `'einfach quotiert'`. Nach der Reparatur kamen 65 weitere Fundstellen
  ans Licht.
- **Ein Sprachwechsel im Betrieb erreichte die gemessenen Texte nicht.**
  Aktivierung, BitLocker und Virenschutz sind fertige Sätze aus einer Messung;
  ein Wörterbuchtausch geht an ihnen vorbei. Das Nachziehen wiederum bewirkte
  im ersten Anlauf nichts, weil es zwei Hintergrundaufgaben gleichzeitig
  anstiess und die zweite abgewiesen wurde — ausgerechnet die mit den drei
  Werten.
- **Die Downloadgrösse eines Updates** ist eine Obergrenze, keine Vorhersage:
  Das tägliche Defender-Signaturupdate meldet 1,4 GB und lädt rund 100 MB.
  Jetzt steht »bis zu« davor.
- **»Wird per Gruppenrichtlinie gesteuert« war ein Fehlalarm.** Windows legt
  beide Richtlinienzweige auch auf einem unverwalteten PC an, nur ohne Werte.
- **Der Sammelcode eines fehlgeschlagenen Updates ist nutzlos** (immer
  0x80240022). Der brauchbare Grund steht eine Ebene tiefer.

## [0.5.1] — 2026-08-29

Der Abnahmelauf zu 0.5.0 auf fremder Hardware — ein Notebook mit Akku, WLAN und
53 gewachsen installierten Programmen. Beide Funde liegen im Pfad, der in 0.5.0
neu dazugekommen ist, und beide waren auf dem Entwicklungsrechner nicht zu
sehen: Dort ist kein Ordner geteilt, und dort ist kein Deinstallierer langsamer
als die Kontrolle danach.

### Behoben

- **Die Restesuche hätte einen Ordner mit fremden Programmen darin gelöscht.**
  Adobe trägt für »Audition 2025« und »Premiere Pro 2025« als Installationsordner
  `C:\Program Files\Adobe` ein — den Sammelordner, unter dem auch Photoshop,
  Illustrator, Dreamweaver und Acrobat wohnen. Die Suche übernahm den Pfad
  ungeprüft, und die feste Liste der Sammelordner kennt nur die Wurzeln selbst
  und Namen wie »Common Files«; eine Ebene tiefer galt alles als sicher. Auf dem
  Abnahmegerät wären das 20,2 GB gewesen, endgültig, ohne Sicherung. Statt zu
  raten, welche Ordner geteilt sind, wird jetzt nachgesehen, wer sonst noch dort
  wohnt: Ein Ordner scheidet aus, wenn ein anderes registriertes Programm dort
  oder darunter liegt. Der eigene Unterordner bleibt erlaubt, sonst wäre unter
  einem geteilten Elternordner gar nichts mehr aufräumbar. Von 124 Fundstellen
  des Geräts bleiben 122 — die zwei, die verschwinden, sind genau die
  gefährlichen.
- **Eine gelungene Deinstallation galt als gescheitert.** SumatraPDF kehrt nach
  0,38 Sekunden mit Erfolg zurück, sein Registry-Eintrag verschwindet erst eine
  Sekunde später. Die Kontrolle danach fragte sofort, sah den Eintrag noch und
  meldete »steht weiter in der Programmliste«. Schwerer wog die Folge: Was nicht
  als entfernt zählt, kommt nicht in die Liste für die Restesuche — die lief
  also gar nicht erst an, und der Rest blieb liegen. `Test-WzProgramGone` hat
  jetzt eine Nachfrist, die der Deinstallationspfad mit zehn Sekunden nutzt.
  Überall sonst antwortet die Prüfung weiter sofort, und der weggeklickte
  Assistent aus 0.5.0 wird nicht verdeckt — sein Eintrag steht auch nach der
  Frist noch da.

### Geprüft

- Die Restesuche ist gegen echte Deinstallierer gelaufen, nicht nur gegen das
  Wegwerf-Programm des Selbsttests: installieren, benutzen, entfernen, Funde
  ansehen, aufräumen, Sicherung nachschlagen.
- Downloads und Installationen über WLAN statt über Kabel — 93 MB in 32 s, ein
  Fehlschlag lässt nichts Halbfertiges liegen, die Nachprüfung über `winget list`
  greift.
- Der Energieplan aus 0.4.0 auf einem Notebook: anlegen, aktivieren, zweiter
  Durchlauf ohne Doppelkopie, zurücknehmen. Die Werte, die Netz und Akku
  unterscheiden, kommen auf diesem Gerät wirklich an — Kühlungsrichtlinie 1/0,
  Turbo-Verhalten 2/3, sichtbar nur über `powercfg /qh`.
- `tools\Test-Undo.ps1` deckt die Restesuche jetzt mit 46 Prüfungen ab; vier
  davon sind neu und halten beide Fehler fest.

## [0.5.0] — 2026-08-28

Deinstallieren wird restlos. Ein Deinstallierer räumt selten alles weg: Der
Installationsordner bleibt liegen, im Startmenü steht noch ein Eintrag, in der Registry
der eigene Schlüssel. Auf einem Kundenrechner summiert sich das über Jahre. WinZii sieht
jetzt nach dem Entfernen nach und räumt die Reste mit Ansage weg.

Weil das die einzige Stelle im Werkzeug ist, die Ordner **endgültig** löscht, steht davor
mehr Prüfung als Funktion.

### Neu

- **Restesuche nach dem Deinstallieren.** Gesucht wird der eingetragene
  Installationsordner, exakt nach dem Programm benannte Ordner unter ProgramData und
  AppData, Startmenü-Einträge und die eigenen Registry-Schlüssel. Ein Dialog zeigt die
  Funde mit Größe; entfernt wird erst nach Bestätigung. Registry-Schlüssel gehen vorher
  als `.reg`-Datei in die Sicherung, die auf der Seite »Rücknahme« auftaucht — für Ordner
  gibt es keine Sicherung, und genau das sagt der Dialog vorher.
- Die Suche ist bewusst eng gehalten: nie eine Wurzel, nie ein Sammelordner wie »Common
  Files«, keine Herausgeber-Schlüssel wie »Google« oder »Adobe«, unter denen mehrere
  Programme wohnen, und Namen unter vier Zeichen fliegen raus. Lieber einen Rest
  übersehen als den falschen Ordner anfassen.
- **Deinstallieren ist eine eigene Seite.** Der Bereich hing bisher unter den
  installierbaren Programmen — erreichbar erst nach gut hundert Katalogzeilen. Jetzt
  steht er als eigener Eintrag in der Seitenleiste zwischen Programme und Office; die
  Gruppe heißt deshalb SOFTWARE statt INSTALLIEREN. Die Liste lädt beim Öffnen der Seite
  von selbst, und nach einem Sprachwechsel liest die Seite neu ein, statt leer
  stehenzubleiben.

### Behoben

- **»Entfernt« hieß nicht immer entfernt.** Programme ohne stillen Schalter öffnen den
  Assistenten des Herstellers. Klickt der Techniker ihn weg, meldet mancher trotzdem
  Rückgabewert 0 — und WinZii schrieb »entfernt« ins Protokoll. Schlimmer: Die Restesuche
  hätte dann den Deinstallationsschlüssel eines Programms angeboten, das noch installiert
  ist. Wäre er entfernt worden, stünde das Programm weder in der Systemsteuerung noch in
  WinZii je wieder — installiert, aber nicht mehr entfernbar. Nach jedem Lauf wird jetzt
  in der Programmliste nachgesehen; steht der Eintrag noch da, ist das ein Fehlschlag mit
  Begründung.
- **Die Programmliste zeigte unter fremdem Konto die falschen Programme.** Der
  HKCU-Zweig wird jetzt wie überall sonst über `Resolve-WzRegistryPath` aufgelöst.
  Beantwortet der Techniker die Rechteanforderung mit dem eigenen Konto, standen dort
  bisher **seine** benutzerbezogenen Programme statt die des Kunden — und die Restesuche
  hätte in seinem Profil aufgeräumt.
- **Store-Apps und Zwischenspeicher sind samt Unterordnern gesperrt.** »WindowsApps«,
  »Packages« und »Temp« galten nur als Ordner selbst als tabu, alles darunter war Beute.
  An den Dateien in `WindowsApps` hängen Rechte, die sich nach einem Löschversuch nicht
  wiederherstellen lassen. »Programs« kam als Sammelordner dazu: unter
  `%LocalAppData%\Programs` wohnen ganze Programmfamilien.
- **Registry-Reste haben ein eigenes Regelwerk bekommen**, in derselben Form wie das für
  Ordner: nur unterhalb von SOFTWARE, nie der Zweig selbst, auch nicht in der Schreibweise
  mit Benutzer-SID. Vorher entschied allein `Test-Path`, ob ein Schlüssel entfernt wird.
- **Beide Regelwerke laufen ein zweites Mal, unmittelbar vor dem Löschen.** Zwischen dem
  Suchen im Hintergrund und der Bestätigung liegt ein Dialog — was danach mit
  `-Recurse -Force` verschwindet, wird noch einmal gegen dieselben Regeln gehalten.
- Fehlt ein Profilordner, entfällt der Zweig, statt dass die Suche mitten im Lauf
  abbricht. Leere Einträge fliegen aus den Listen, bevor `@()` aus einem `$null` ein
  einelementiges Feld macht.
- **Am Fenster-Mindestmaß brach die Sicherheitskarte mitten im Wort** — der offene Punkt
  aus 0.4.1. Aus »Systemlaufwerk nicht verschlüsselt« wurde »Systemlaufwer k«, aus
  »Echtzeitschutz an« ein »Echtzeitschut z«. BitLocker nennt jetzt den
  Laufwerksbuchstaben wie die übrige Ausgabe (»C: an · D: aus«), und im Echtzeitschutz
  steckt ein weiches Trennzeichen: bei Platznot wird daraus »Echtzeit-schutz«, sonst
  bleibt es unsichtbar. Bei 1000×560 nachgemessen.

### Geprüft

- **`tools\Test-Undo.ps1` hat einen achten Abschnitt.** 40 Prüfungen: beide Regelwerke
  gegen Pfade und Schlüssel, die es wirklich gibt und die trotzdem niemand anfassen darf,
  die Ableitung des Ordnernamens aus dem Anzeigenamen, die Erfolgskontrolle nach dem
  Deinstallieren — und die ganze Kette an einem Wegwerf-Programm, das der Abschnitt selbst
  anlegt: finden, Testmodus, Abweisung eines gesperrten Ordners, entfernen,
  `.reg`-Sicherung, `undo.json`. Der Abschnitt braucht keine Administratorrechte.

## [0.4.1] — 2026-08-13

Der erste Abnahmelauf auf fremder Hardware, nach `docs/ABNAHME.md` — ein Notebook mit
Akku und WLAN statt des Entwicklungsrechners. Sechs Befunde, alle aus derselben Familie
wie der Audit davor: Etwas wird gemeldet, das so nicht stimmt.

### Behoben

- **»kein Akku vorhanden« auf einem Notebook mit Akku.** Die Erkennung hing allein an der
  WMI-Klasse `BatteryStaticData`, und die steigt auf dem Abnahmegerät mit einem
  Providerfehler aus. Der `catch` verschluckte ihn, und weil das Dashboard die Akkuzeile
  nur bei `Present` zeichnet, fiel sie ersatzlos weg. Jetzt entscheiden drei Quellen über
  »vorhanden«; fehlt danach eine Kapazität, kommt sie aus dem powercfg-Akkubericht. Auf
  dem Gerät: 80256 mWh Auslegung, 52121 mWh heute, **35 % Verschleiß**.
- **Der Energieplan wurde nie wiedererkannt.** Sein Name enthält ein »—«, das die
  Konsolen-Codepage nicht kennt; aus der Ausgabe von powercfg kommt ein schlichter
  Bindestrich zurück. Der Namensvergleich traf deshalb nie: Jeder Durchlauf hätte eine
  weitere Kopie angelegt, und der Eintrag galt selbst direkt nach dem Anwenden als »nicht
  angewendet«. Gesucht wird jetzt über die Registry — verlustfrei und ungefiltert, denn
  `powercfg /list` zeigt auf demselben Gerät nur einen von sieben Plänen.
- **Ein angefangener Office-Vorrat galt als vollständig.** Der Abnahmelauf brach einen
  Download nach 75 Sekunden ab: Katalogdatei und Paket-Cabs lagen schon da,
  `stream.x64.x-none.dat` hatte 0 Byte — und WinZii meldete 39 MB als »vollständig«. Beim
  Kunden ohne Netz ist das die Installation, die nicht startet. Geprüft werden jetzt die
  Dateien, die zuletzt kommen und die Masse ausmachen: die neutralen Programmdateien und
  die der gewählten Sprache, dazu eine Untergrenze für den ganzen Satz.
- **»Abbrechen« beendete das gestartete Programm nicht.** Es stoppte die
  PowerShell-Pipeline, während der Prozess weiterlief und der Runspace in »Stopping«
  hängen blieb. `Invoke-WzProcess` wartet jetzt in Schritten und sieht dazwischen nach.
  Beendet wird nur, wo der Aufrufer es erlaubt: bei den beiden reinen Downloads. Ein
  laufender Deinstallierer läuft weiter zu Ende.
  **Für Office reicht das nicht**, und das steht jetzt auch so im Protokoll: `setup.exe`
  ist nur die Vorderseite, geladen wird vom Click-to-Run-Dienst von Windows. Nach dem
  Abbruch wuchs der Ordner von 39 MB auf 2,5 GB weiter.
- **Der Energieplan meldet es, wenn er nichts bewirken kann.** Was Netz und Akku
  unterscheidet, sind Kühlungsrichtlinie und Turbo-Verhalten. Lässt ein Gerät beide nicht
  setzen, bleibt ein Plan übrig, der sich wie der bisherige verhält — das steht jetzt als
  Warnung im Protokoll. Auf dem Abnahmegerät sind beide zwar aus der Energieoberfläche
  ausgeblendet (`Attributes=1`), ließen sich aber setzen; die Warnung blieb dort deshalb
  zu Recht stumm. `powercfg /query` zeigt sie danach trotzdem nicht an.
- **Die dokumentierten Prüfbefehle liefen auf einem frischen Rechner nicht.** Windows 11
  liefert die ExecutionPolicy als »Restricted« aus; der allererste Befehl der
  Abnahme-Anleitung brach ab. `Start.bat` war nie betroffen, nur die Dokumentation ließ
  `-ExecutionPolicy Bypass` weg.

### Geprüft

- Verbindungsprüfung und Internetzugang **über WLAN**, ohne Kabel im Gerät: fünf Schritte
  grün, kein Zertifikats-Fehlalarm.
- **Energieplan von Hand durchgespielt**, eleviert: anlegen, aktivieren, vorheriger Plan
  bleibt daneben stehen, zweiter Durchlauf legt keine zweite Kopie an, Rücknahme macht den
  alten Plan wieder aktiv und die Kopie verschwindet.
- **Startdauer gemessen** (Punkt 6): 57,5 s im Mittel über zehn Startvorgänge, größte
  Bremsen `DuckDuckGo.exe` mit 39,3 s und der Virenscanner mit 33,5 s. Das ist der
  Referenzwert, gegen den nach einer Optimierung gemessen wird.
- **7-Zip wirklich installiert** und über `winget list` nachgewiesen.
- winget-Erkennung fünfzehnmal hintereinander ohne einen einzigen Aussetzer.
- BitLocker-Ausgabe gegen `manage-bde` gegengehalten.
- **Die Oberfläche auf 1092×614** (Punkt 8): Konsole startet eingeklappt und lässt sich mit
  einem Klick wieder aufziehen, die Seitenleiste holt den aktiven Eintrag ins Bild — auch
  bei »Protokoll«, dem letzten der dreizehn —, die Werte fluchten innerhalb jeder Karte,
  und kein Bedienelement liegt außerhalb des Fensters.
- Die neun Kennungen der Rubrik **Sicherheit** lösen sich alle über `winget show` auf.

### Bekannt und offen

- **Am Mindestmaß 1000×560 bricht eine Karte mitten im Wort.** Nachgemessen: Der Wert
  bekommt 97,6 px, »Systemlaufwerk« braucht in JetBrains Mono 12 genau 100,8 px — es
  fehlen **4 px**, und daraus wird »Systemlaufwer k«. Bei 1092×614, der Größe eines
  1366er-Laptops, sind es 128 px und alles passt. Betroffen ist die engste der drei
  Dashboard-Karten; erreichbar bleibt alles.

### Geändert

- `Test-Undo` Abschnitt 7 legt seinen Wegwerf-Plan jetzt unter einem Namen mit demselben
  Geviertstrich an wie der echte Katalogeintrag. Vorher war es reines ASCII — deshalb
  blieb der Fehler unentdeckt, obwohl der Abschnitt den zweiten Durchlauf ausdrücklich
  prüft. `Test-Process` prüft den Abbruch in vier Fällen.
- Neu: `tools\Test-Office.ps1` baut einen Office-Vorrat im TEMP-Ordner Schritt für Schritt
  nach — von »gar nichts da« bis »vollständig« — und hält jeder Stufe das Urteil von
  `Test-WzOfficeCache` entgegen. Die großen Dateien sind dünn besetzt: 2 GB logische
  Größe, kein geschriebenes Byte.

## [0.4.0] — 2026-08-12

Ein vollständiger Audit, ausgelöst von drei Beobachtungen auf einem Laptop: Programme
ließen sich nicht installieren, Office nicht einrichten, und nach der Optimierung fühlte
sich das Gerät **langsamer** an. Alle drei haben dieselbe Wurzel — WinZii wurde auf genau
einem Rechner entwickelt, auf dem alles schon vorhanden war. Der winget-Zwischenspeicher
gefüllt, winget im Suchpfad, das elevierte Konto dasselbe wie das angemeldete. Jede
`Test-Path`-Weiche trifft dort den bequemen Zweig; die eigentliche Download- und
Installationslogik lief nie.

### Behoben — Programme

- **winget wurde unter fremder Elevierung nicht gefunden.** Die Auflösung kennt jetzt drei
  Wege (Suchpfad, Appx-Paket über alle Benutzer, Ordnersuche ohne feste Architektur) und
  probiert sie der Reihe nach durch, bis einer wirklich antwortet. Direkt nach der
  Einrichtung liegt im Suchpfad ein Alias, der noch gar nicht startet — daran blieb die
  Suche vorher hängen.
- **»winget gefunden« ohne jede Prüfung.** `Test-WzWinget` setzte den Zustand, ohne den
  Rückgabewert anzusehen. Native Programme werfen in PowerShell keine Ausnahme, der
  `try/catch` allein prüfte also nichts.
- **Rückgabewerte von winget** stehen jetzt als Katalog in `data\wingetcodes.json`: Erfolg,
  »schon vorhanden«, »Neustart nötig« (**das ist Erfolg**, galt bisher als Fehlschlag),
  Quellenfehler, Abbruch. Von rund vierzig Werten waren drei bekannt.
- **Nach der Installation wird nachgesehen** (`winget list --id --exact`), statt dem
  Rückgabewert zu glauben. Erst dann zählt ein Programm als installiert und erscheint im
  Übergabeblatt.
- **Klicks werden nicht mehr stumm verworfen.** Wer während des Startscans auf
  »Installieren« drückte, bekam nur eine Protokollzeile. Jetzt sagt ein Dialog, was gerade
  läuft — und die Knöpfe sind bis zum Ende des Scans deaktiviert.
- **Der Download-Weg ist gehärtet**: Größenprüfung, Erkennung von HTML-Fehlerseiten,
  Löschen der Teildatei bei Fehlschlag, Proxy-Anmeldung mit den Windows-Zugangsdaten.
- **Der Kunde bekommt winget mit.** `Add-AppxPackage` richtet nur für das gerade angemeldete
  Konto ein — nach der Übergabe stand der Kunde ohne da.

### Behoben — Office

- **Die Erfolgsmeldung war eine Behauptung.** Das Bereitstellungswerkzeug liefert notorisch
  Rückgabewert 0, auch wenn nichts installiert wurde, und schreibt die Wahrheit nur ins
  Protokoll — das nie gelesen wurde. Jetzt wird protokolliert (auf den Datenträger, nicht
  in `%TEMP%` des elevierten Kontos), das Protokoll auf die bekannten Fehlernummern geprüft
  und zusätzlich nachgesehen, ob Office wirklich da ist.
- **Microsoft 365 Single/Family** als Variante ergänzt. Privatkunden konnten die bisher
  installierte Unternehmensfassung **nie** aktivieren — Office blieb im Lesemodus. Das ist
  der wahrscheinlichste Grund, warum Office »nicht funktionierte«, obwohl es installiert war.
- **Bitness-Konflikt statt Abbruch.** Vorhandenes 32-Bit-OEM-Office blockiert eine
  64-Bit-Installation. Die vorhandene Bitness wird jetzt gelesen, angezeigt, und der Dialog
  bietet die Wahl: ebenfalls 32-Bit installieren oder das vorhandene zuerst entfernen.
- **Office entfernen, gestuft** — neuer Knopf. Stufe 1 sanft über dasselbe
  Bereitstellungswerkzeug (`<Remove All>` samt MSI-Altinstallationen), Stufe 2 brachial mit
  Store-Fassung, Produktschlüsseln und Ordnerresten, mit Wiederherstellungspunkt und
  doppelter Bestätigung.
- **Volumenlizenz-Schlüssel** lässt sich eingeben. Er wird erst unmittelbar vor dem Start
  eingesetzt und danach wieder aus der Datei entfernt — auf dem Datenträger bleibt er nicht.
- **Der Vorrat wird ehrlich bewertet.** Bisher galt er ab 500 MB als vollständig; ein voller
  Satz hat 2 bis 4 GB. Geprüft wird jetzt, ob die Datenablage von Office wirklich da ist.
- Maskierung für XML-Sonderzeichen (ein `&` im Pfad erzeugte unlesbares XML),
  `AllowCdnFallback="False"` gegen stilles Nachladen, Platzprüfung auf dem Systemlaufwerk,
  und die winget-Verfügbarkeit wird **vor** dem LibreOffice-Dialog geprüft.

### Behoben — die Optimierung, die bremste

- **Zwei vorausgewählte Einträge machten den Rechner langsamer** und galten als »geringes
  Risiko«. Beide sind jetzt abgewählt, als mittleres Risiko eingestuft und benennen ihren
  Preis: Ohne Schnellstart dauert jeder Kaltstart zehn bis dreißig Sekunden länger; ohne die
  Autostart-Verzögerung startet auf schwacher Hardware alles gleichzeitig mit dem Desktop.
- **Die Energieeinstellung kannte keinen Unterschied zwischen Netzteil und Akku.**
  `perf-power-high` schaltete stur auf »Höchstleistung«, und zwar für beide Betriebsarten
  gemeinsam — auf einem Notebook kostet das Laufzeit, weshalb der Eintrag abgewählt blieb und
  praktisch nie zum Einsatz kam. Dazu scheiterte er ausgerechnet dort, wo er gebraucht wird:
  Er rief `powercfg /setactive` auf eine GUID auf, die `powercfg /list` auf vielen Geräten gar
  nicht aufführt. Auf dem Testgerät liegt der Höchstleistungsplan zwar in der Registry, wählbar
  ist aber nur »Ausbalanciert«. Der Hinweis schob den Fehlschlag auf modernen Standby; dort
  traf das nicht zu, `powercfg /a` meldet klassisches S3.

  An seine Stelle tritt **»Leistung am Netz, Ausdauer auf Akku«** mit dem neuen Aktionstyp
  `powerplan`. WinZii legt einen eigenen Energieplan an und setzt darin getrennte Werte je
  Betriebsart: Am Netzteil darf der Lüfter hochdrehen, statt den Takt zu senken, und der Turbo
  greift ohne Zurückhaltung; auf Akku umgekehrt. Der vorhandene Plan wird nicht angefasst — die
  Rücknahme schaltet zurück und löscht die Kopie, in dieser Reihenfolge, weil sich ein aktiver
  Plan nicht löschen lässt. Ein zweiter Durchlauf erkennt den Plan am Namen wieder, statt eine
  weitere Kopie anzulegen. Alles läuft über GUIDs und einen selbst vergebenen Namen, damit
  nichts an der übersetzten powercfg-Ausgabe hängt: »Wechselstromeinstellung« hier,
  »AC Power Setting Index« auf einem englischen Kundengerät. Was der Eintrag **nicht** tut,
  steht ebenfalls in seiner Beschreibung — der Spitzentakt am Netz steigt nicht, der war nie
  gedeckelt.
- **Kommando-Aktionen hatten keinen ablesbaren Zustand.** `Test-WzTweakState` kannte den Typ
  `command` nicht, die Zahl prüfbarer Aktionen blieb null und die Seite meldete »unbekannt«.
  Der Katalog kann jetzt eine Prüfvorschrift (`state`) nennen, deren Ausgabe gegen ein Muster
  gehalten wird; fehlt sie, bleibt der Zustand offen, statt einen zu behaupten, der nie
  gemessen wurde. Dieselbe Prüfung trägt den neuen Energieplan-Eintrag. Kommando-Aktionen
  kennen außerdem einen `fallback`, der nach einem Fehlschlag die fehlende Voraussetzung
  schafft und den Befehl ein zweites Mal versucht.
- **Ein vorausgewählter Eintrag stand dauerhaft auf »teilweise«.** Bei `ai-copilot-policy`
  stimmten fünf von sechs Werten; den sechsten, `CopilotDisabledReason`, schreibt Windows mit
  seinem eigenen Grund um. Der Eintrag wirkte, sah in der Oberfläche aber nach halber Arbeit
  aus. Solche Werte lassen sich jetzt mit `verify: false` kennzeichnen: gesetzt werden sie
  weiterhin, als Nachweis taugen sie nicht.
- **Erfolg wurde behauptet, wo nichts geschah.** Drei Handler fangen ihre Fehler selbst ab —
  ein Eintrag, bei dem kein einziges Paket entfernt wurde, erschien trotzdem als erledigt.
- **Ohne `.reg`-Sicherung im Technikerfall.** Bei Elevierung mit einem fremden Konto lieferte
  die Pfadumschreibung `$null`, und der Export stieg kommentarlos aus — für **jeden**
  HKCU-Wert entstand keine Sicherung, während die Seite das Gegenteil versprach.
- `perf-animations-off` schrieb »Benutzerdefiniert« statt »Beste Leistung« und meldete
  trotzdem AKTIV. `Stop-Service` lief ohne Erfolgsprüfung. `requiresReboot` wurde auch bei
  fehlgeschlagenen Einträgen gesetzt.
- `Get-WzRoot` griff im Notfall eine Ebene zu tief und suchte die Kataloge unter `src\data\`,
  sobald ein Prüfwerkzeug einzelne Module einbindet statt `main.ps1` zu starten — maßgeblich
  ist jetzt der Ort der Moduldatei. Die Zustandsprüfung für App-Pakete zählt nur noch mit,
  wenn `Get-WzAppxMatches` überhaupt geladen ist, statt hart zu scheitern. `Test-Undo.ps1`
  lässt keinen leeren Ordner mit dem Rechnernamen mehr zurück.
- **Der Wiederherstellungspunkt sagt jetzt, was er kostet**: Ist der Systemschutz aus — auf
  OEM-Geräten der Normalfall —, schaltet WinZii ihn dauerhaft ein.
- Der Bestätigungsdialog zeigt, **welche** Werte und Dienste angefasst werden.

### Neu — Rubrik »Sicherheit« im Programmkatalog

Neun Einträge, jede Paketkennung gegen die winget-Quellen geprüft: **AdwCleaner**
und **Malwarebytes** (aus den Techniker-Werkzeugen herübergezogen), **Emsisoft
Emergency Kit** als tragbarer Zweitscanner, **ESET AV Remover** für die Reste alter
Virenscanner, **OSArmor** als Verhaltenssperre, **DefenderUI** für die
Defender-Einstellungen hinter den Gruppenrichtlinien, **Windows Firewall Control**
und **simplewall** für ausgehende Verbindungen, **VeraCrypt** für Geräte ohne
BitLocker.

Nichts davon ist vorausgewählt, und jede Beschreibung nennt den Preis: dass
Malwarebytes als Premium-Testversion startet und 14 Tage lang ein zweiter Wächter
mitläuft, dass OSArmor auch harmlose Programme anhält, dass die Firewall-Werkzeuge
erst einmal alles blockieren.

### Behoben — sporadisch »winget nicht gefunden«

`Test-WzWinget` hängte `| Select-Object -First 1` an den Versionsaufruf. Die Auswahl
beendet die Pipeline, sobald sie ihre Zeile hat, und reißt winget mitten im Lauf ab —
der Rückgabewert ist dann -1 statt 0, je nach Zeitverhalten mal so und mal so. Die
Programmseite meldete deshalb sporadisch, winget sei nicht vorhanden, obwohl es lief.

### Behoben — Netzwerkprüfung

- **Ein Fehlalarm blockierte jede Installation.** Die Internetprüfung lief über HTTPS gegen
  die Prüfseite von Windows, die für Klartext-HTTP gedacht ist. Ergebnis: »Sicherheitszertifikat
  abgelehnt«, während im selben Lauf Dateien von Microsoft geladen wurden. Jetzt zwei Schritte:
  HTTP für die Erkennung von Anmeldeportalen, HTTPS für das, was Downloads brauchen.

### Zweisprachig

- **Die Oberfläche schaltet zwischen Deutsch und Englisch um**, sofort und ohne Neustart.
  Der Sprachknopf sitzt unten in der Seitenleiste; die Wahl liegt auf dem Datenträger, nicht
  im Benutzerprofil. Rahmen und alle dreizehn Seiten sind übersetzt — Messwerte, Dialoge und
  Protokoll folgen. Sieben weitere Sprachen sind vorbereitet.

### Schlanker

- Der nie benutzte Aktionstyp `cbsPackage` samt Handler, die feste
  Abhängigkeitsliste im winget-Bootstrap, drei tote Funktionen und vier XAML-Namen ohne
  Verweis sind entfernt. Die FAT32-Prüfung, die XML-Erzeugung und der Katalogzugriff standen
  doppelt da und sind zusammengelegt.

### Prüfwerkzeuge

- **`tools\Test-Undo.ps1`** spielt Sicherung und Rücknahme an einem eigenen
  Registry-Schlüssel durch — setzen, `.reg`-Sicherung, `undo.json`, zurücknehmen,
  Ausgangszustand. Dazu die Kommando-Aktionen an einer Wegwerfdatei statt an einer
  Systemeinstellung: Der Hauptbefehl gelingt nur, wenn der Fallback vorher die Marke
  angelegt hat — und ohne Fallback bleibt ein Fehlschlag ein Fehlschlag, damit der neue
  Zweig keine echten Fehler verschluckt. Zuletzt der Energieplan, als einziger Abschnitt mit
  einem echten Eingriff: anlegen, aktivieren, ein zweiter Durchlauf ohne weitere Kopie,
  zurücknehmen — und der vorherige Plan muss wieder aktiv, die Kopie verschwunden sein. Ohne
  Administratorrechte wird dieser Teil übersprungen statt zu scheitern. 45 Prüfungen, davon
  sieben nur mit Administratorrechten.
- **Der Sandbox-Test** deckt fünf weitere Wege ab: winget-Auffindung ohne Suchpfad, echte
  Installation samt Nachprüfung, die Rückgabewert-Tabelle gegen erfundene Codes, das Laden
  des Office-Bereitstellungswerkzeugs, und die Office-Entfernung auf einem System ohne
  Office. Er hat in diesem Durchgang zwei Fehler gefunden, die kein Standbild zeigt.
- **`tools\Invoke-Analyzer.ps1`** lief zum ersten Mal — bis dahin fehlte PSScriptAnalyzer,
  und ein Werkzeug, das nie läuft, prüft nichts. Ergebnis über den ganzen Bestand: **0 Fehler**,
  keine Syntax, die auf PowerShell 5.1 scheitern würde. Die Warnungen sind bis auf eine
  `PSAvoidGlobalVars` und treffen damit das bewusste Muster für die Hintergrund-Runspaces.
  Die eine Ausnahme: Auf der Datenseite wurde die Gesamtzahl der OneDrive-Platzhalter
  berechnet und dann nie verwendet — sie steht jetzt im Bestätigungsdialog, wo sie hingehört.
  Wer vor einem Download steht, der eine Viertelstunde dauern kann, sollte vorher wissen,
  um wie viele Dateien es geht.

## [0.3.0] — 2026-08-04

Zwei Halbfertiges zu Ende gebaut. Zum einen war der Datenumzug nur zur Hälfte da:
WLAN-Netze, Lesezeichen, Drucker und Netzlaufwerke wanderten heraus, aber zu keinem
Export gab es ein Gegenstück. Zum anderen sammelte WinZii an mehreren Stellen Daten
ein, die anschließend niemand las.

### Neu

- **Seite »Zurückspielen«** — die fehlende Hälfte. Sie findet die Sicherungen unter
  `offline\daten`, richtet WLAN-Netze wieder ein, spielt Lesezeichen in das passende
  Browser-Profil zurück, legt Drucker an und verbindet Netzlaufwerke. Auch die Sicherung
  eines **anderen** Rechners lässt sich einspielen; sie ist in jedem Dialog ausdrücklich
  als solche benannt.

  Die Seite sagt vorher, was nicht gehen wird, statt es hinterher zu melden: fehlende
  Druckertreiber, Browser-Profile, die es auf diesem PC nicht gibt, WLAN-Netze, die ohne
  Schlüssel gesichert wurden, und ein laufender Browser, der zurückgespielte Lesezeichen
  beim Beenden wieder überschreiben würde. Eine vorhandene Lesezeichen-Datei wird vor dem
  Ersetzen als `.winzii-vorher` daneben gelegt.
- **Geräteliste sichern** auf der Datenseite. Drucker und Netzlaufwerke wurden bisher nur
  angezeigt — ohne diesen Export gab es zum Zurückspielen überhaupt keine Daten.
- **Dateiumzug** — kopiert die persönlichen Ordner eines Kontos mit `robocopy` auf ein
  anderes Laufwerk. Das Systemlaufwerk fällt als Ziel weg, denn eine Sicherung auf dieselbe
  Platte überlebt weder eine Neuinstallation noch einen Plattendefekt. Gekennzeichnet wird,
  was schiefgehen kann: zu wenig Platz, FAT32 mit seiner 4-GB-Grenze, und der
  WinZii-Datenträger selbst, auf den Kundendaten nicht gehören. Weder `/MOVE` noch `/MIR`
  noch `/PURGE` kommen vor — die Quelle bleibt vollständig erhalten.
- **OneDrive herunterladen.** Bisher warnte WinZii nur vor Platzhaltern. Jetzt löst es
  »Immer auf diesem Gerät behalten« aus und wartet auf den Abschluss. Ohne laufenden
  OneDrive-Dienst passiert nichts, und genau das steht dann da; bleibt die Zahl der
  Platzhalter eine Minute lang stehen, wird das gemeldet statt weiter gewartet.

### Sichtbar gemacht, was schon gemessen wurde

- **Das Dashboard kennt jetzt die eigenen Empfehlungen.** Platte über 90 % voll,
  Virenschutz veraltet, Windows nicht aktiviert, Datenträger meldet einen Fehler,
  Notebook unverschlüsselt, Akku verschlissen — diese Sätze entstanden bisher nur beim
  Drucken des Übergabeblatts.
- **Startdauer im Diagnosebericht**: Durchschnitt, die letzten Startvorgänge aufgeteilt in
  Windows selbst und Autostart, und die Bremser mit Namen und Sekunden.
- **Zuverlässigkeitsverlauf** — Abstürze, Programmfehler und Installationen als Zeitleiste.
  Beantwortet die Frage, ob ein Problem mit einer Installation zusammenfällt. Die Funktion
  dafür war fertig gebaut und hatte null Aufrufer.
- **Einzelposten im Übergabeblatt**: nicht mehr nur »14 Programme entfernt«, sondern
  welche.
- **90-Tage-Aufteilung** bei jeder Bereinigungskategorie: »339 Datei(en), davon 125 älter
  als 90 Tage (2,8 GB)«.
- **Zuletzt benutzt** bei fremden Benutzerprofilen, ab einem Jahr als Warnung — damit keine
  40 GB Karteileichen mitkopiert werden.
- Kleinteile aus denselben Abfragen: MAC-Adresse im Geräteblatt, Druckertreiber neben dem
  Anschluss, Gerätekategorie vor jedem Treiber (aus »irgendein Treiber ist neun Jahre alt«
  wird »der **Grafik**treiber«), Balken für Akkuverschleiß und SSD-Abnutzung, und eine
  Aufrüst-Empfehlung, wenn keine SSD verbaut ist oder weniger als 8 GB Arbeitsspeicher
  stecken.

### Behoben

- **Kommazahlen erschienen mit Punkt.** »74.2 s« stand direkt neben »13,1 GB« — das sah
  nach zwei verschiedenen Programmen aus. Betroffen waren Startdauer, Treiberalter,
  BIOS-Alter, Bildschirmdiagonale, Betriebsstunden und die Dauer jeder Aufgabe.
- **`Format-WzAgo` rechnete über verstrichene Stunden** und nannte gestern 23:50 Uhr
  »heute«. Jetzt zählen Kalendertage.
- **Der Seitentest führte eine fest eingetragene Liste** und übersprang die neue Seite
  stillschweigend — er meldete weiter »alles in Ordnung«. Die Liste kommt jetzt aus dem
  Verzeichnis, in der Reihenfolge der Navigation.
- **Gerätekategorien standen in Großbuchstaben und auf Englisch** (`HIDCLASS`, `MEDIA`),
  wie eine Registry-Ausgabe. Eine Tabelle übersetzt die geläufigen; Unbekanntes wird
  durchgereicht statt geraten.
- **README**: 41 statt 40 Eingriffe, 33/7/1 statt 34/6/1 (beide Sprachfassungen).

### Vom Sandbox-Lauf und vom ausgepackten Archiv gefunden

Diese drei standen nie im Quelltext auf, sondern erst beim Probieren auf einem fremden
System und beim Start aus dem fertigen ZIP:

- **Die Seite »Zurückspielen« lief auf einen Fehler, wenn noch nichts gesichert war** —
  also beim allerersten Start von einem frisch ausgepackten Stick. `@($null)` ist ein
  einelementiges Feld, aber PowerShell lehnt es an einem Pflichtparameter als NULL ab.
  Dieselbe Falle steckte in der Programmseite, wenn kein Programm gefunden wurde.
- **Drucker ließen sich nicht anlegen, wenn ihr Treiber noch nicht eingerichtet war** —
  der Normalfall nach einer Neuinstallation. WinZii holt ihn jetzt aus dem Treiberspeicher
  von Windows, bevor es aufgibt, und nennt bei einem Fehlschlag den Grund.
- **`Add-PrinterPort` wurde auf Anschlüsse angesetzt, die sich gar nicht anlegen lassen.**
  `USB001`, `PORTPROMPT:` oder `DOT4_001` entstehen mit dem Gerät, nicht auf Zuruf; der
  Versuch endete in einer nichtssagenden Windows-Meldung. Netzwerkdrucker über eine
  IP-Adresse legt WinZii vollständig an, alles andere wird übersprungen und im Ergebnis
  ausdrücklich benannt. Scheitert das Anlegen danach doch, wird der eben erzeugte
  Anschluss wieder entfernt statt als Karteileiche zurückzubleiben.

### Aufgeräumt

- `New-WzCard` war gebaut und hatte null Aufrufe — Optimierung, Bereinigung und Programme
  bauten dieselbe Karte je von Hand.
- Der Sandbox-Selbsttest prüft jetzt auch das Zurückspielen: Sicherung finden, WLAN-Profil
  lesen, einen Netzwerkdrucker anlegen und beim zweiten Lauf nicht doppelt, einen
  USB-Anschluss ehrlich ablehnen, und einen echten robocopy-Durchlauf samt Unterordnern.
- `README.en.md` fehlte im Release-Archiv — wer das ZIP auspackte, fand nur die deutsche
  Fassung.

## [0.2.2] — 2026-08-03

Erster Testlauf in der Windows Sandbox — auf einem frisch aufgesetzten Windows, das
nichts von diesem Projekt weiß. Er hat auf Anhieb zwei echte Fehler gefunden.

### Behoben

- **Die winget-Nachinstallation scheiterte** — genau der Fall, für den sie da ist. Der
  App Installer verlangt inzwischen zusätzlich die **WindowsAppRuntime**, die in der fest
  eingetragenen Abhängigkeitsliste fehlte; die Installation brach mit `0x80073CF3` ab.
  Die Abhängigkeiten kommen jetzt als versionsgleiches Paket aus demselben Release wie
  der App Installer selbst und wachsen damit automatisch mit. Die alte Liste bleibt als
  Rückfall. In der Sandbox nachgewiesen: winget v1.29.280 läuft danach.
- **Die Netzwerk-Diagnose blieb am Router hängen**, wenn dieser keine Ping-Anfragen
  beantwortet — bei Firmen-Gateways und virtuellen Netzen der Normalfall. Sie meldete
  »Es hängt bei: Router«, während daneben Downloads liefen. Ein stummer Router ist jetzt
  nur noch ein Hinweis; ob wirklich etwas klemmt, entscheiden Namensauflösung und
  Internetzugang. Schlagen beide fehl, wird der Router weiterhin benannt.

### Neu

- **`tools\Test-Sandbox.wsb`** — Selbsttest, der beim Öffnen der Sandbox von selbst
  losläuft: Smoke-Test, Start über den Launcher mit Bildschirmabbild, echte Optimierungen
  anwenden, Registry nachlesen und zurücknehmen, Netzwerk-Diagnose und
  winget-Nachinstallation. Bericht und Abbild landen unter `sandbox-ergebnis\<Zeit>\` und
  überleben das Schließen der Sandbox.

## [0.2.1] — 2026-08-02

Robustheit auf fremden Rechnern — die offenen Funde der Veröffentlichungs-Prüfung.

### Behoben

- **Elevierung mit einem fremden Konto:** Beantwortet ein Techniker die
  Rechteanforderung mit seinem eigenen Konto, zeigten `HKCU:` und die
  Benutzerpfade auf dessen Profil. Die Seite »Daten« meldete dann »OneDrive nicht
  eingerichtet« und fand keine Browser-Profile, und die Bereinigung räumte das
  falsche Profil auf. OneDrive, Outlook, Browser, Bereinigung und die
  »angemeldet«-Kennung arbeiten jetzt mit dem Profil des Anwenders am Bildschirm —
  im Normalfall (gleiches Konto) ändert sich nichts.
- **Benutzerprofile ohne Lesezugriff** wurden ganz aus der Sicherungs-Checkliste
  gelassen, weil »Zugriff verweigert« wie »fehlt« aussah. Sie erscheinen jetzt mit
  dem Hinweis, dass sie nicht lesbar sind.
- **Energiesparplan:** Die Rücknahme stellte stur auf »Ausbalanciert« und verwarf
  damit den vorher aktiven Plan (etwa einen Herstellerplan oder »Ultimative
  Leistung«). Der aktive Plan wird jetzt vor der Umstellung eingefangen und bei der
  Rücknahme exakt wiederhergestellt. Auf Geräten ohne Höchstleistungsplan gibt es
  statt eines rohen Fehlercodes eine erklärte Meldung.
- **Office-Installation** beendet laufende Office-Programme ohne eigene Nachfrage
  (`FORCEAPPSHUTDOWN`). Der Dialog nennt jetzt ausdrücklich, welche Programme
  gerade laufen und dass ungespeicherte Dokumente verloren gehen.
- **Ohne Adminrechte** meldete die App-Suche still nur das eigene Konto; jetzt
  steht der Hinweis im Protokoll.

### Neu

- **Abbrechen-Knopf** in der Statusleiste für die Bestandsaufnahmen (Daten,
  Geräte, Speicherplatz-Analyse, Programmliste). Eingriffe bleiben bewusst nicht
  abbrechbar.
- **Fortschritt und Zeitbudget** bei der Daten-Aufnahme: je Konto eine
  Protokollzeile, bei OneDrive alle 20 000 Dateien eine Zwischenmeldung. Bricht
  die Zählung nach 45 Sekunden ab, sagt die Seite »Prüfung unvollständig« statt
  eine beruhigende, aber halbe Zahl zu zeigen.
- **Englisches README** (`README.en.md`) — die Oberfläche bleibt deutsch.

### Geändert

- Das Fenster passt sich beim Start an die Arbeitsfläche an und kommt mit
  1000 × 560 Punkten aus (vorher mindestens 1060 × 640 — zu groß für 1366 × 768
  bei 125 % Skalierung).
- Wird der Systemschutz für den Wiederherstellungspunkt erst eingeschaltet, steht
  das jetzt im Protokoll und im Dialog.
- Die Auswahl beim Treiber-Zurückspielen markiert Sicherungen **anderer Rechner**
  deutlich.
- Entfernte mitgelieferte Apps: Meldung »nicht verfügbar (Windows Home)« beim
  BitLocker-Dienst korrigiert (Home hat den Dienst ebenfalls); Akkuverschleiß
  kann nicht mehr negativ werden.

## [0.2.0] — 2026-08-01

Schwerpunkt: WinZii war stark darin, einen PC zu *verändern*, und schwach darin, ihn zu
*verstehen* und zu *dokumentieren*, was es getan hat. Diese Fassung schließt beides.

### Neu

- **Seite „Daten"** — beantwortet vor jeder Neuinstallation, was gesichert werden muss:
  Profilgrößen je Konto, Outlook-Datendateien, Browser-Profile, Drucker, Netzlaufwerke,
  Produktschlüssel. Warnt vor **OneDrive-Platzhaltern**, die im Explorer wie Dateien
  aussehen, aber nichts enthalten — wer die kopiert, sichert leere Hüllen. Exportiert
  Lesezeichen, WLAN-Zugänge und BitLocker-Wiederherstellungsschlüssel.
- **Seite „Treiber"** — Geräte mit Fehlercode im Klartext statt als Nummer,
  Treiberbestand nach Alter sortiert, Sicherung auf den Datenträger und Rückspielung
  per `pnputil`.
- **Übergabeblatt** — fasst in Kundensprache zusammen, was gemacht wurde, wie viel Platz
  gewonnen wurde, wie der PC ausgestattet ist und was noch ansteht. Mit Feldern für
  Techniker, Kunde und Auftragsnummer.
- **Programme deinstallieren** als zweiter Bereich auf der Seite „Programme": dieselbe
  Liste wie in der Systemsteuerung, mit Suchfeld. Still, wo das Programm es zulässt.
- **Netzwerk-Diagnose** — misst der Reihe nach Netzwerkkarte, IP-Adresse, Router,
  Namensauflösung und Internetzugang und benennt die passende Maßnahme, statt zu raten.
  Unterscheidet dabei „kein Internet" von Anmeldeseite, Zertifikatsfehler und Sperre.
- **Virenschnellprüfung** und **Startdauer** aus dem Leistungsprotokoll.
- **Geräteblatt auf dem Dashboard** — Grafikkarte, Bildschirme, BIOS-Stand,
  RAM-Steckplätze samt Höchstausbau und Akkuverschleiß in Prozent.
- **52 statt 28 Programme** im Katalog, mit den neuen Bereichen Datenrettung und
  Sicherung, Belastungstest und Laufzeitumgebungen.

### Behoben

- **`Invoke-WzProcess` lieferte immer `ExitCode = $null`.** `Start-Process -PassThru`
  ohne `-Wait` füllt den Wert unter PowerShell 5.1 nicht. Damit meldete jedes externe
  Werkzeug einen Fehlschlag — und die Dateisystemprüfung meldete umgekehrt *immer*
  „keine Fehler gefunden".
- **Meldungen aus Hintergrundarbeiten erreichten die Konsole nie.** Der Dispatcher kann
  keinen Skriptblock ausführen, der zu einem anderen Runspace gehört; der Aufruf schlug
  kommentarlos fehl.
- **Der Start über den Launcher scheiterte bei bereits erhöhten Rechten.** `main.ps1`
  wurde mit dem Aufrufoperator geladen, wodurch die Module in einem Bereich landeten, den
  die Ereignisbehandlungen von WPF nicht sehen.
- **`takeown` war fest auf die deutsche Antwort verdrahtet** (`/d j`). Auf jedem
  nicht-deutschen Windows scheiterte damit die Besitzübernahme, und `Windows.old` blieb
  liegen.
- **WinZii stürzte ab, bevor ein Fenster erschien**, wenn der Datenträger
  schreibgeschützt war oder von einem Netzwerkpfad gestartet wurde.
- **DNS-Umstellung ohne Rückweg.** Die bisherigen Server werden jetzt vor der Änderung
  gesichert; der Dialog verspricht keine Umkehrbarkeit mehr, die es nicht gab.
- **Widgets abschalten meldete auf Windows 10 Erfolg, ohne zu wirken** — der Eintrag
  schrieb Windows-11-Schlüssel. Jetzt zwei getrennte Einträge.
- Entfernte mitgelieferte Apps werden protokolliert; vorher gab es dazu keinerlei
  Aufzeichnung.
- Der Datenträgerzustand konnte den Befund des vorherigen Laufwerks übernehmen, wenn ein
  Laufwerk keine Zustandswerte lieferte.
- Lesbarkeit: alle Schrift- und Flächenkontraste erfüllen jetzt WCAG 2.1 AA. Dialoge
  lassen sich auf vier Wegen schließen (Schließkreuz, Escape, Klick daneben, Abbrechen).

### Geändert

- Systemabfrage von 29 s auf 0,7 s, Bereinigungsanalyse von 72 s auf 4 s.
- Der Credit lautet jetzt `// code: haZii.org` statt `// webdesign:` — WinZii ist ein
  Werkzeug, keine Webseite.

## [0.1.0] — 2026-07-30

Erste Fassung. Zehn Seiten: Dashboard, Diagnose, Optimierung, KI-Entfernung, Bereinigung,
Programme, Office, Autostart, Reparatur, Protokoll. Portabel vom USB-Stick, ohne
Installation, mit Wiederherstellungspunkt, Registry-Export, Undo-Datei und Testmodus.

[Unveröffentlicht]: https://github.com/haZiinstinct/WinZii/compare/v0.8.1...HEAD
[0.8.2]: https://github.com/haZiinstinct/WinZii/compare/v0.8.1...v0.8.2
[0.8.1]: https://github.com/haZiinstinct/WinZii/compare/v0.8.0...v0.8.1
[0.8.0]: https://github.com/haZiinstinct/WinZii/compare/v0.7.0...v0.8.0
[0.7.0]: https://github.com/haZiinstinct/WinZii/compare/v0.6.0...v0.7.0
[0.6.0]: https://github.com/haZiinstinct/WinZii/compare/v0.5.3...v0.6.0
[0.5.3]: https://github.com/haZiinstinct/WinZii/compare/v0.5.2...v0.5.3
[0.5.2]: https://github.com/haZiinstinct/WinZii/compare/v0.5.1...v0.5.2
[0.5.1]: https://github.com/haZiinstinct/WinZii/compare/v0.5.0...v0.5.1
[0.5.0]: https://github.com/haZiinstinct/WinZii/compare/v0.4.1...v0.5.0
[0.4.1]: https://github.com/haZiinstinct/WinZii/compare/v0.4.0...v0.4.1
[0.4.0]: https://github.com/haZiinstinct/WinZii/compare/v0.3.0...v0.4.0
[0.3.0]: https://github.com/haZiinstinct/WinZii/compare/v0.2.2...v0.3.0
[0.2.2]: https://github.com/haZiinstinct/WinZii/compare/v0.2.1...v0.2.2
[0.2.1]: https://github.com/haZiinstinct/WinZii/compare/v0.2.0...v0.2.1
[0.2.0]: https://github.com/haZiinstinct/WinZii/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/haZiinstinct/WinZii/releases/tag/v0.1.0
