# Seite "Dashboard" — Systemübersicht.
# Zweistufig: die schnellen Daten stehen sofort, Lizenz/Verschlüsselung/
# Virenschutz werden danach im Hintergrund nachgeladen (siehe Core.System).

function Initialize-WzDashboardPage {
    $syncHash.DashBtnDiagnose.Add_Click({ Show-WzPage -Id 'Diagnostics' })
    $syncHash.DashBtnToolbox.Add_Click({ Show-WzPage -Id 'Toolbox' })
    $syncHash.DashBtnCleanup.Add_Click({ Show-WzPage -Id 'Cleanup' })
    $syncHash.DashBtnOptimize.Add_Click({ Show-WzPage -Id 'Optimizer' })
    $syncHash.DashBtnAi.Add_Click({ Show-WzPage -Id 'AiRemoval' })
    $syncHash.DashBtnApps.Add_Click({ Show-WzPage -Id 'Apps' })
    $syncHash.DashBtnRefresh.Add_Click({ Update-WzDashboardPage -Force })
    $syncHash.DashBtnSnapshotSave.Add_Click({ Start-WzSnapshotSave })
    $syncHash.DashBtnSnapshotCompare.Add_Click({ Start-WzSnapshotCompare })

    # Nur nachsehen, ob es eine Momentaufnahme gibt — das ist ein Dateizugriff.
    # Der Vergleich selbst liest alle Programme und prüft achtundvierzig
    # Optimierungen nach; er läuft erst auf Knopfdruck.
    Update-WzSnapshotCard
}

function Update-WzDashboardPage {
    param([switch]$Force)

    if ($syncHash.SystemInfo -and -not $Force) {
        Write-WzDashboardCards -Info $syncHash.SystemInfo
        if ($syncHash.SecurityInfo) { Write-WzDashboardSecurity -Security $syncHash.SecurityInfo }
        return
    }

    if ($Force) {
        $syncHash.SystemInfo = $null
        $syncHash.SecurityInfo = $null
    }

    Invoke-WzTask -Name (Get-WzText 'dash.taskSystem') -Silent -ScriptBlock {
        Get-WzSystemInfo
    } -OnComplete {
        param($info)
        if (-not $info) {
            Write-WzLog (Get-WzText 'dash.logNoSystemData') -Level Error
            return
        }
        $syncHash.SystemInfo = $info
        # Der allererste Stand bleibt liegen — das Übergabeblatt vergleicht
        # damit später den freien Speicher.
        if (-not $syncHash.SessionStartInfo) { $syncHash.SessionStartInfo = $info }
        Write-WzDashboardCards -Info $info
        Write-WzLog (Get-WzText 'dash.logWindows' @{ name = $info.OsCaption; version = $info.OsVersion; build = $info.OsBuild }) -Level Info

        # Stufe 2 anstoßen (Lizenz, BitLocker, Virenschutz, Laufwerkszustand)
        Invoke-WzTask -Name (Get-WzText 'dash.taskSecurity') -Silent -ScriptBlock {
            Get-WzSecurityInfo
        } -OnComplete {
            param($security)
            if (-not $security) { return }
            $syncHash.SecurityInfo = $security
            Write-WzDashboardSecurity -Security $security
            Write-WzLog (Get-WzText 'dash.logSecurity' @{ aktivierung = $security.Activation; bitlocker = $security.BitLocker }) -Level Info
        }
    }
}

function Write-WzDashboardCards {
    param([Parameter(Mandatory = $true)]$Info)

    # --- Windows ----------------------------------------------------------
    $syncHash.DashOsTitle.Text = $Info.OsCaption
    $rows = $syncHash.DashOsRows
    $rows.Children.Clear()
    [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblVersion') "$($Info.OsVersion)  ·  Build $($Info.OsBuild)"))
    [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblEdition') $Info.OsEdition))
    [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblArchitecture') $Info.OsArchitecture))
    [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblLanguage') $Info.OsLanguage))
    if ($Info.InstallDate) {
        $age = [math]::Round(((Get-Date) - $Info.InstallDate).TotalDays)
        [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblInstalled') `
            (Get-WzText 'dash.installedAgo' @{ datum = $Info.InstallDate.ToString('d', (Get-WzLanguageCulture)); tage = $age })))
    }

    # --- Hardware ---------------------------------------------------------
    $syncHash.DashHwTitle.Text = if ($Info.Model -and $Info.Model -ne 'n/v') {
        "$($Info.Manufacturer) $($Info.Model)".Trim()
    } else { Get-WzText 'dash.unknownSystem' }
    $rows = $syncHash.DashHwRows
    $rows.Children.Clear()
    [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblCpu') $Info.CpuName))
    [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblCores') `
        (Get-WzText 'dash.coresThreads' @{ kerne = $Info.CpuCores; threads = $Info.CpuThreads })))
    [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblRam') (Format-WzBytes $Info.RamTotalBytes)))
    if ($Info.RamTotalBytes -gt 0) {
        [void]$rows.Children.Add((New-WzMeter -Percent $Info.RamUsedPercent `
            -Caption (Get-WzText 'dash.ramUsed' @{ prozent = $Info.RamUsedPercent; frei = (Format-WzBytes $Info.RamFreeBytes) })))
    }
    if ($Info.RamModules.Count -gt 0) {
        $speeds = ($Info.RamModules | Where-Object { $_.Speed } | Select-Object -ExpandProperty Speed -Unique) -join '/'
        $moduleText = Get-WzText 'dash.moduleCount' @{ anzahl = $Info.RamModules.Count }
        if ($speeds) { $moduleText += " · $speeds MHz" }
        [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblModules') $moduleText))
    }
    if ($Info.RamSlots -gt 0) {
        # Die Aufrüstfrage: Ist noch ein Steckplatz frei, und wie viel geht rein?
        $free = $Info.RamSlots - $Info.RamSlotsUsed
        $slotText = Get-WzText 'dash.slotsUsed' @{ belegt = $Info.RamSlotsUsed; gesamt = $Info.RamSlots }
        if ($Info.RamMaxBytes -gt 0) { $slotText += " · max. $(Format-WzBytes $Info.RamMaxBytes)" }
        [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblSlots') $slotText -Kind $(if ($free -gt 0) { 'ok' } else { 'normal' })))
    }
    [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblChassis') `
        $(if ($Info.IsLaptop) { Get-WzText 'dash.chassisNotebook' } else { Get-WzText 'dash.chassisDesktop' })))
    if ($Info.Battery -and $Info.Battery.Present) {
        $batteryKind = if ($null -eq $Info.Battery.WearPercent) { 'normal' }
                       elseif ($Info.Battery.WearPercent -ge 40) { 'warn' }
                       elseif ($Info.Battery.WearPercent -lt 20) { 'ok' }
                       else { 'normal' }
        [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblBattery') $Info.Battery.Verdict -Kind $batteryKind))
        if ($null -ne $Info.Battery.WearPercent) {
            $caption = if ($Info.Battery.DesignmWh -gt 0 -and $Info.Battery.FullmWh -gt 0) {
                Get-WzText 'dash.batteryLostDetail' @{
                    prozent = [int]$Info.Battery.WearPercent
                    aktuell = (Format-WzNumber ($Info.Battery.FullmWh / 1000))
                    soll    = (Format-WzNumber ($Info.Battery.DesignmWh / 1000))
                }
            } else {
                Get-WzText 'dash.batteryLost' @{ prozent = [int]$Info.Battery.WearPercent }
            }
            [void]$rows.Children.Add((New-WzMeter -Percent ([int]$Info.Battery.WearPercent) -Caption $caption))
        }
        $chargeParts = @()
        if ($null -ne $Info.Battery.ChargePercent) { $chargeParts += "$($Info.Battery.ChargePercent) %" }
        if ($Info.Battery.StatusText) { $chargeParts += $Info.Battery.StatusText }
        if ($Info.Battery.CycleCount -gt 0) { $chargeParts += Get-WzText 'dash.batteryCycles' @{ anzahl = $Info.Battery.CycleCount } }
        if ($chargeParts.Count -gt 0) {
            [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblBatteryCharge') ($chargeParts -join ' · ')))
        }
    }

    Write-WzDashboardDevices -Info $Info

    # --- Sicherheit (Platzhalter bis Stufe 2 fertig ist) ------------------
    if (-not $syncHash.SecurityInfo) {
        $syncHash.DashSecTitle.Text = Get-WzText 'dash.secChecking'
        $rows = $syncHash.DashSecRows
        $rows.Children.Clear()
        [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblActivation') (Get-WzText 'dash.queried')))
        [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblBitLocker') (Get-WzText 'dash.queried')))
        [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblDefender') (Get-WzText 'dash.queried')))
    }

    # --- Datenträger ------------------------------------------------------
    $rows = $syncHash.DashDiskRows
    $rows.Children.Clear()
    if ($Info.Volumes.Count -eq 0) {
        [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblDrives') (Get-WzText 'dash.noDrives')))
    }
    foreach ($volume in $Info.Volumes) {
        $label = if ($volume.Label) { "$($volume.Letter) $($volume.Label)" } else { $volume.Letter }
        [void]$rows.Children.Add((New-WzInfoRow $label `
            (Get-WzText 'dash.freeOf' @{ frei = (Format-WzBytes $volume.FreeBytes); gesamt = (Format-WzBytes $volume.SizeBytes) })))
        [void]$rows.Children.Add((New-WzMeter -Percent $volume.UsedPercent `
            -Caption (Get-WzText 'dash.usedPercent' @{ prozent = $volume.UsedPercent })))
    }

    # --- Netzwerk ---------------------------------------------------------
    $rows = $syncHash.DashNetRows
    $rows.Children.Clear()
    if ($Info.Network.Count -eq 0) {
        [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblStatus') (Get-WzText 'dash.noConnection') -Kind 'warn'))
    }
    foreach ($adapter in $Info.Network) {
        [void]$rows.Children.Add((New-WzInfoRow $adapter.Adapter $adapter.IPv4))
        if ($adapter.Gateway) { [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblGateway') $adapter.Gateway)) }
        if ($adapter.Dns) { [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblDns') $adapter.Dns)) }
    }

    # --- Sitzung ----------------------------------------------------------
    $rows = $syncHash.DashSessionRows
    $rows.Children.Clear()
    [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblUptime') (Format-WzUptime $Info.Uptime)))
    if ($Info.LastBoot) {
        [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblLastBoot') `
            $Info.LastBoot.ToString('g', (Get-WzLanguageCulture))))
    }
    [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblDomain') $Info.Domain))
    [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblSignedIn') $Info.UserName))
    [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblStick') `
        (Get-WzText 'dash.stickFree' @{ laufwerk = $Info.StickDrive; frei = (Format-WzBytes $Info.StickFreeBytes) })))
    [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblWinget') `
        $(if ($Info.WingetAvailable) { Get-WzText 'dash.wingetAvailable' } else { Get-WzText 'dash.wingetMissing' }) `
        -Kind $(if ($Info.WingetAvailable) { 'ok' } else { 'warn' })))

    Write-WzDashboardNotices -Info $Info
}

function Write-WzDashboardDevices {
    <#
    .SYNOPSIS
        Füllt die Karten Grafik, Anzeige und Firmware.
    #>
    param([Parameter(Mandatory = $true)]$Info)

    # --- Grafik -----------------------------------------------------------
    $gpus = @($Info.Gpus)
    $syncHash.DashGpuTitle.Text = if ($gpus.Count -eq 0) { Get-WzText 'dash.gpuNotQueryable' } else { $gpus[0].Name }
    $rows = $syncHash.DashGpuRows
    $rows.Children.Clear()
    foreach ($gpu in $gpus) {
        if ($gpus.Count -gt 1) { [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblCard') $gpu.Name)) }
        if ($gpu.MemoryBytes -gt 0) {
            [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblVram') (Format-WzBytes $gpu.MemoryBytes)))
        }
        if ($gpu.Resolution) { [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblResolution') $gpu.Resolution)) }
        [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblDriver') $gpu.DriverVersion))
    }
    if ($gpus.Count -eq 0) {
        [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblResult') (Get-WzText 'dash.noGpu') -Kind 'warn'))
    }

    # --- Anzeige ----------------------------------------------------------
    $monitors = @($Info.Monitors)
    $syncHash.DashMonitorTitle.Text = switch ($monitors.Count) {
        0       { Get-WzText 'dash.monitors0' }
        1       { Get-WzText 'dash.monitors1' }
        default { Get-WzText 'dash.monitorsN' @{ anzahl = $monitors.Count } }
    }
    $rows = $syncHash.DashMonitorRows
    $rows.Children.Clear()
    foreach ($monitor in $monitors) {
        $parts = @()
        if ($monitor.Inches -gt 0) { $parts += "$(Format-WzNumber $monitor.Inches)″" }
        if ($monitor.Year -gt 0) { $parts += Get-WzText 'dash.monitorYear' @{ jahr = $monitor.Year } }
        $label = "$($monitor.Vendor) $($monitor.Name)".Trim()
        [void]$rows.Children.Add((New-WzInfoRow $label ($parts -join ' · ') -LabelWidth 140))
    }
    if ($monitors.Count -eq 0) {
        # Über Fernwartung ist das normal und kein Fehler
        [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblResult') (Get-WzText 'dash.noMonitor')))
    }

    # --- Firmware ---------------------------------------------------------
    $syncHash.DashFirmwareTitle.Text = if ($Info.BiosVersion -ne 'n/v') {
        "BIOS $($Info.BiosVersion)"
    } else { Get-WzText 'dash.gpuNotQueryable' }
    $rows = $syncHash.DashFirmwareRows
    $rows.Children.Clear()
    if ($Info.BiosDate) {
        $years = Format-WzNumber (((Get-Date) - $Info.BiosDate).TotalDays / 365.25) (Get-WzText 'dash.unitYearsOld')
        [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblBiosDate') `
            "$($Info.BiosDate.ToString('d', (Get-WzLanguageCulture))) · $years"))
    }
    [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblVendor') $Info.BiosVendor))
    [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblBoard') $Info.BaseBoard))
    if ($Info.SerialNumber) {
        [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblSerial') $Info.SerialNumber -Kind 'ok'))
    } else {
        [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblSerial') (Get-WzText 'dash.serialNone')))
    }
}

function Write-WzDashboardSecurity {
    <#
    .SYNOPSIS
        Füllt die Sicherheitskarte, sobald Stufe 2 fertig ist.
    #>
    param([Parameter(Mandatory = $true)]$Security)

    $activationOk = [bool]$Security.ActivationOk
    $syncHash.DashSecTitle.Text = if ($activationOk) { Get-WzText 'dash.secTitleOk' } else { Get-WzText 'dash.secTitleCheck' }

    $rows = $syncHash.DashSecRows
    $rows.Children.Clear()
    [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblActivation') $Security.Activation `
        -Kind $(if ($activationOk) { 'ok' } else { 'warn' })))
    if ($Security.PSObject.Properties['HasFirmwareKey']) {
        $fwText = if ($Security.HasFirmwareKey) { Get-WzText 'dash.firmwareKeyPresent' } else { Get-WzText 'dash.firmwareKeyNone' }
        [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblFirmwareKey') $fwText `
            -Kind $(if ($Security.HasFirmwareKey) { 'ok' } else { 'normal' })))
    }
    [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblBitLocker') $Security.BitLocker))
    [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblDefender') $Security.Defender `
        -Kind $(if ($Security.DefenderOk) { 'ok' } else { 'warn' })))
    [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblSecureBoot') $Security.SecureBoot))
    [void]$rows.Children.Add((New-WzInfoRow (Get-WzText 'dash.lblTpm') $Security.Tpm))

    # Die Hinweisleiste neu aufbauen: Erst jetzt sind Aktivierung, Virenschutz
    # und Laufwerkszustand bekannt — genau die Befunde, aus denen die
    # Empfehlungen entstehen.
    if ($syncHash.SystemInfo) { Write-WzDashboardNotices -Info $syncHash.SystemInfo }

    # Laufwerkszustand an die Datenträgerkarte anhängen
    foreach ($disk in $Security.PhysicalDisks) {
        $health = if ($disk.Health -eq 'Healthy') { Get-WzText 'dash.diskHealthy' } else { $disk.Health }
        [void]$syncHash.DashDiskRows.Children.Add((New-WzInfoRow $disk.MediaType `
            "$($disk.Model) · $(Format-WzBytes $disk.SizeBytes) · $health" `
            -Kind $(if ($disk.Health -eq 'Healthy') { 'ok' } else { 'warn' })))
    }
}

function Write-WzDashboardNotices {
    param([Parameter(Mandatory = $true)]$Info)

    $notices = $syncHash.DashNotices
    $notices.Items.Clear()
    if ($Info.PendingReboot) {
        $rebootNotice = New-WzNotice -Kind 'warn' `
            -Text ((Get-WzText 'dash.noticeReboot' @{ grund = $Info.PendingReboot }) + ' ' + (Get-WzText 'dash.noticeRebootClick'))
        $rebootNotice.Cursor = [Windows.Input.Cursors]::Hand
        $rebootNotice.Add_MouseLeftButtonUp({ Start-WzRebootConfirm })
        [void]$notices.Items.Add($rebootNotice)
    }
    if ($syncHash.WriteBlocked -or -not (Test-WzWritableRoot)) {
        # Auf einem schreibgeschützten Stick läuft WinZii weiter, kann aber weder
        # Protokoll noch Sicherungen noch Berichte ablegen. Das gehört sichtbar
        # nach oben und nicht nur ins Protokoll, das es ja gerade nicht gibt.
        [void]$notices.Items.Add((New-WzNotice -Kind 'warn' `
            -Text (Get-WzText 'dash.noticeWriteBlocked')))
    }
    if ($Info.StickIsFat32) {
        [void]$notices.Items.Add((New-WzNotice -Kind 'warn' `
            -Text (Get-WzText 'dash.noticeFat32')))
    }
    if ($syncHash.DryRun) {
        [void]$notices.Items.Add((New-WzNotice -Kind 'info' `
            -Text (Get-WzText 'dash.noticeDryRun')))
    }
    if ($syncHash.UpdateAvailable) {
        $upd = $syncHash.UpdateAvailable
        $updNotice = New-WzNotice -Kind 'info' -Text (Get-WzText 'dash.noticeUpdate' @{ version = $upd.Version; adresse = $upd.Url })
        $updNotice.Cursor = [Windows.Input.Cursors]::Hand
        $updUrl = $upd.Url
        $updNotice.Add_MouseLeftButtonUp({ Start-Process $updUrl }.GetNewClosure())
        [void]$notices.Items.Add($updNotice)
    }

    if ($syncHash.SecurityInfo) {
        foreach ($recommendation in (Get-WzSystemRecommendations -Info $Info `
                -Security $syncHash.SecurityInfo -Actions (Get-WzActions))) {
            if ($recommendation.Id -eq 'reboot') { continue }
            $kind = if ($recommendation.Kind -eq 'err') { 'error' } else { $recommendation.Kind }
            [void]$notices.Items.Add((New-WzNotice -Kind $kind -Text $recommendation.Text))
        }
    }
}

function Start-WzRebootConfirm {
    $answer = Show-WzConfirm -Title (Get-WzText 'dash.rebootTitle') `
        -Message (Get-WzText 'dash.rebootMessage') `
        -ConfirmText (Get-WzText 'dash.btnRebootNow') -Danger
    if (-not $answer.Confirmed) { return }

    Invoke-WzTask -Name (Get-WzText 'dash.rebootTitle') -ScriptBlock {
        Invoke-WzReboot
    } -OnComplete {
        param($result)
        if (-not $result) { return }
        if (-not $result.Success -or $syncHash.DryRun) {
            Show-WzInfo -Title (Get-WzText 'dash.rebootTitle') -Message $result.Summary
        }
    }
}

# --- Seit dem letzten Besuch -----------------------------------------------

function Update-WzSnapshotCard {
    <#
    .SYNOPSIS
        Zeigt, ob es eine Momentaufnahme dieses Rechners gibt und wie alt sie ist.
    .NOTES
        Der Vergleich selbst läuft NICHT beim Seitenaufbau: Er liest alle
        installierten Programme und prüft achtundvierzig Optimierungen nach,
        das dauert. Das Dashboard soll sofort dastehen.
    #>
    $snapshot = Get-WzSavedSnapshot
    $syncHash.DashSnapshotTitle.Text = if (-not $snapshot) {
        Get-WzText 'snap.none'
    } else {
        $when = $null
        try { $when = [datetime]::Parse($snapshot.created) } catch { }
        if ($when) {
            Get-WzText 'snap.have' @{ zeit = (Format-WzAgo $when) }
        } else {
            Get-WzText 'snap.haveUndated'
        }
    }
    $syncHash.DashBtnSnapshotCompare.IsEnabled = [bool]$snapshot
    $syncHash.DashSnapshot.Children.Clear()
}

function Start-WzSnapshotSave {
    $existing = Get-WzSavedSnapshot
    if ($existing) {
        $answer = Show-WzConfirm -Title (Get-WzText 'snap.saveTitle') `
            -Message (Get-WzText 'snap.overwriteMessage') `
            -ConfirmText (Get-WzText 'snap.btnSave')
        if (-not $answer.Confirmed) { return }
    }

    Invoke-WzTask -Name (Get-WzText 'snap.taskSave') -Cancelable -ScriptBlock {
        Save-WzSnapshot
    } -OnComplete {
        param($result)
        if (-not $result) { return }
        Show-WzInfo -Title (Get-WzText 'snap.saveTitle') `
            -Message $(if ($result.Success) {
                Get-WzText 'snap.saved' @{ anzahl = $result.Programs }
            } else {
                Get-WzText 'snap.saveFailed'
            }) -Items @($result.Path | Where-Object { $_ })
        Update-WzSnapshotCard
    }
}

function Start-WzSnapshotCompare {
    $syncHash.DashSnapshotTitle.Text = Get-WzText 'snap.comparing'
    $syncHash.DashSnapshot.Children.Clear()

    Invoke-WzTask -Name (Get-WzText 'snap.taskCompare') -Cancelable -ScriptBlock {
        Compare-WzSnapshot
    } -OnComplete {
        param($diff)
        if (-not $diff) { return }
        Write-WzSnapshotDiff -Diff $diff
    }
}

function Write-WzSnapshotDiff {
    <#
    .SYNOPSIS
        Trägt den Vergleich in die Karte ein.
    #>
    param([Parameter(Mandatory = $true)]$Diff)

    $container = $syncHash.DashSnapshot
    $container.Children.Clear()

    if (-not $Diff.HasSnapshot) {
        $syncHash.DashSnapshotTitle.Text = Get-WzText 'snap.none'
        return
    }

    $syncHash.DashSnapshotTitle.Text = if ($Diff.Since) {
        Get-WzText 'snap.compared' @{ zeit = (Format-WzAgo $Diff.Since) }
    } else {
        Get-WzText 'snap.haveUndated'
    }

    # Die zurückgedrehten Optimierungen zuerst — mit lesbaren Namen statt roher
    # Katalog-Kennungen und direktem Sprungknopf in den Optimierer.
    $lost = @($Diff.LostTweaks)
    if ($lost.Count -gt 0) {
        $nameById = @{}
        foreach ($tw in @(Get-WzTweaks)) { $nameById[$tw.id] = $tw.name }
        $lostLabels = @($lost | ForEach-Object { if ($nameById.ContainsKey($_)) { $nameById[$_] } else { $_ } })
        [void]$container.Children.Add((New-WzInfoRow (Get-WzText 'snap.rowLostTweaks') `
            (Get-WzText 'snap.lostTweaksValue' @{ anzahl = $lost.Count; liste = ($lostLabels -join ', ') }) `
            -Kind 'warn' -LabelWidth 190))

        $jumpBtn = New-Object Windows.Controls.Button
        $jumpBtn.Style = $syncHash.Window.FindResource('WzBtnChip')
        $jumpBtn.Content = Get-WzText 'snap.btnMarkLost'
        $jumpBtn.HorizontalAlignment = 'Left'
        $jumpBtn.Margin = New-Object Windows.Thickness(0, 4, 0, 8)
        $lostIds = @($lost)
        $jumpBtn.Add_Click({ Select-WzOptimizerTweaks -Ids $lostIds }.GetNewClosure())
        [void]$container.Children.Add($jumpBtn)
    } else {
        [void]$container.Children.Add((New-WzInfoRow (Get-WzText 'snap.rowLostTweaks') `
            (Get-WzText 'snap.lostTweaksNone') -Kind 'ok' -LabelWidth 190))
    }

    # Die Beschriftungen werden hier ausgeschrieben statt über eine Kennung
    # zusammengesetzt: Test-Language gleicht benutzte gegen definierte
    # Schlüssel ab und sucht dafür nach dem Aufruf im Quelltext. Steht der
    # Schlüssel in einer Variablen, hält der Abgleich ihn für tot.
    foreach ($pair in @(
        @((Get-WzText 'snap.rowAddedPrograms'), @($Diff.AddedPrograms), 'warn'),
        @((Get-WzText 'snap.rowRemovedPrograms'), @($Diff.RemovedPrograms), 'normal'),
        @((Get-WzText 'snap.rowUpdatedPrograms'), @($Diff.UpdatedPrograms), 'ok'),
        @((Get-WzText 'snap.rowAddedAutostart'), @($Diff.AddedAutostart), 'warn')
    )) {
        $items = @($pair[1])
        if ($items.Count -eq 0) { continue }
        # Höchstens acht Einträge in einer Zeile — der Rest wird gezählt.
        $shown = @($items | Select-Object -First 8)
        $text = $shown -join ', '
        if ($items.Count -gt $shown.Count) {
            $text += Get-WzText 'snap.andMore' @{ anzahl = ($items.Count - $shown.Count) }
        }
        [void]$container.Children.Add((New-WzInfoRow $pair[0] $text -Kind $pair[2] -LabelWidth 190))
    }

    foreach ($volume in @($Diff.SpaceChange)) {
        if ([math]::Abs($volume.Bytes) -lt 100MB) { continue }
        $text = if ($volume.Bytes -gt 0) {
            Get-WzText 'snap.spaceMore' @{ groesse = (Format-WzBytes $volume.Bytes) }
        } else {
            Get-WzText 'snap.spaceLess' @{ groesse = (Format-WzBytes ([math]::Abs($volume.Bytes))) }
        }
        [void]$container.Children.Add((New-WzInfoRow (Get-WzText 'snap.rowSpace' @{ laufwerk = $volume.Letter }) `
            $text -Kind $(if ($volume.Bytes -lt 0) { 'warn' } else { 'ok' }) -LabelWidth 190))
    }

    if ($container.Children.Count -le 1 -and $lost.Count -eq 0) {
        [void]$container.Children.Add((New-WzInfoRow (Get-WzText 'snap.rowResult') `
            (Get-WzText 'snap.nothingChanged') -Kind 'ok' -LabelWidth 190))
    }
}
