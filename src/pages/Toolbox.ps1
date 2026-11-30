# Seite "Reparatur" — Netzwerk, Systemdateien, Windows Update, Drucker,
# Caches, Sicherung und System-Automatik.

function Initialize-WzToolboxPage {
    $syncHash.ToolBtnNetDiag.Add_Click({ Start-WzNetworkDiagnosis })
    $syncHash.ToolBtnNetFix.Add_Click({
        switch ([string]$syncHash.ToolBtnNetFix.Tag) {
            'renew' { Start-WzNetworkRenew }
            'dns'   { Start-WzDnsChange -Provider 'Cloudflare' }
            'reset' { Start-WzNetworkReset }
            'time'  { Start-WzTimeSync }
        }
    })
    $syncHash.ToolBtnSfc.Add_Click({ Start-WzRepairTool -Kind 'sfc' })
    $syncHash.ToolBtnDism.Add_Click({ Start-WzRepairTool -Kind 'dism' })
    $syncHash.ToolBtnChkdsk.Add_Click({ Start-WzRepairTool -Kind 'chkdsk' })
    $syncHash.ToolBtnScan.Add_Click({ Start-WzDefenderQuickScan })
    $syncHash.ToolBtnRenew.Add_Click({ Start-WzNetworkRenew })
    $syncHash.ToolBtnNetReset.Add_Click({ Start-WzNetworkReset })
    $syncHash.ToolBtnWuReset.Add_Click({ Start-WzUpdateReset })
    $syncHash.ToolBtnSpooler.Add_Click({ Start-WzSpoolerRepair })
    $syncHash.ToolBtnStoreReset.Add_Click({ Start-WzStoreReset })
    $syncHash.ToolBtnIconCache.Add_Click({ Start-WzIconCacheRepair })
    $syncHash.ToolBtnRestorePoint.Add_Click({ Start-WzRestorePoint })
    $syncHash.ToolBtnTimeSync.Add_Click({ Start-WzTimeSync })
    $syncHash.ToolBtnFirmwareActivate.Add_Click({ Start-WzFirmwareActivate })
    $syncHash.ToolBtnUefiReboot.Add_Click({ Start-WzUefiReboot })

    foreach ($pair in @(
        @('ToolBtnDnsCloudflare', 'Cloudflare'),
        @('ToolBtnDnsQuad9', 'Quad9'),
        @('ToolBtnDnsGoogle', 'Google'),
        @('ToolBtnDnsAuto', 'Auto')
    )) {
        $button = $syncHash[$pair[0]]
        $provider = $pair[1]
        $button.Add_Click({ Start-WzDnsChange -Provider $provider }.GetNewClosure())
    }

    [void]$syncHash.ToolNotices.Items.Add((New-WzNotice -Kind 'info' `
        -Text (Get-WzText 'tool.noticeAsksFirst')))
}

# --- Netzwerk prüfen -------------------------------------------------------

function Start-WzNetworkDiagnosis {
    $syncHash.NetDiagTitle.Text = Get-WzText 'tool.checking'
    $syncHash.NetDiagSteps.Children.Clear()
    $syncHash.NetDiagVerdict.Items.Clear()
    $syncHash.ToolBtnNetFix.Visibility = [Windows.Visibility]::Collapsed
    $syncHash.ToolBtnNetFix.Tag = ''

    Invoke-WzTask -Name (Get-WzText 'tool.taskNetDiag') -ScriptBlock {
        Invoke-WzNetworkDiagnosis
    } -OnComplete {
        param($diagnosis)
        if (-not $diagnosis) { return }
        Write-WzNetworkDiagnosis -Diagnosis $diagnosis
    }
}

function Write-WzNetworkDiagnosis {
    param([Parameter(Mandatory = $true)]$Diagnosis)

    $failed = @($Diagnosis.Steps | Where-Object { $_.Status -eq 'fail' })
    $syncHash.NetDiagTitle.Text = if ($Diagnosis.Ok) {
        Get-WzText 'tool.netOk'
    } elseif ($failed.Count -gt 0) {
        Get-WzText 'tool.netStuckAt' @{ schritt = $failed[0].Name }
    } else {
        Get-WzText 'tool.netOdd'
    }

    $container = $syncHash.NetDiagSteps
    $container.Children.Clear()
    foreach ($step in $Diagnosis.Steps) {
        $kind = switch ($step.Status) {
            'ok'   { 'ok' }
            'warn' { 'warn' }
            default { 'error' }
        }
        $mark = switch ($step.Status) {
            'ok'   { '✓' }
            'warn' { '!' }
            default { '✗' }
        }
        [void]$container.Children.Add((New-WzInfoRow "$mark $($step.Name)" $step.Detail -Kind $kind))
    }

    $verdictKind = if ($Diagnosis.Ok) { 'ok' } else { 'warn' }
    [void]$syncHash.NetDiagVerdict.Items.Add((New-WzNotice -Kind $verdictKind -Text $Diagnosis.Verdict))
    [void]$syncHash.NetDiagVerdict.Items.Add((New-WzNotice -Kind 'info' -Text $Diagnosis.Recommendation))

    # 1-Klick-Reparaturknopf passend zum erkannten Fehlerbild
    $fixLabel = switch ($Diagnosis.FixHint) {
        'renew' { Get-WzText 'tool.fixBtnRenew' }
        'dns'   { Get-WzText 'tool.fixBtnDns' }
        'reset' { Get-WzText 'tool.fixBtnReset' }
        'time'  { Get-WzText 'tool.fixBtnTime' }
        default { '' }
    }
    if ($fixLabel) {
        $syncHash.ToolBtnNetFix.Content = $fixLabel
        $syncHash.ToolBtnNetFix.Tag = $Diagnosis.FixHint
        $syncHash.ToolBtnNetFix.Visibility = [Windows.Visibility]::Visible
    } else {
        $syncHash.ToolBtnNetFix.Visibility = [Windows.Visibility]::Collapsed
        $syncHash.ToolBtnNetFix.Tag = ''
    }

    Write-WzLog $Diagnosis.Verdict -Level $(if ($Diagnosis.Ok) { 'Ok' } else { 'Warn' })
}

function Start-WzDefenderQuickScan {
    $answer = Show-WzConfirm -Title (Get-WzText 'tool.scanTitle') `
        -Message (Get-WzText 'tool.scanMessage') `
        -ConfirmText (Get-WzText 'tool.btnScanStart')
    if (-not $answer.Confirmed) { return }

    Invoke-WzTask -Name (Get-WzText 'tool.scanTitle') -ScriptBlock {
        Start-WzDefenderScan
    } -OnComplete {
        param($scan)
        if (-not $scan) { return }
        Add-WzAction -Area 'Sicherheit' -Summary (Get-WzText 'tool.actionScan' @{ ergebnis = $scan.Summary })
        Show-WzInfo -Title (Get-WzText 'tool.scanTitle') -Message $scan.Summary -Items @($scan.Threats)
    }
}

# --- Netzwerk reparieren ---------------------------------------------------

function Start-WzNetworkRenew {
    Invoke-WzTask -Name (Get-WzText 'tool.taskRenew') -ScriptBlock {
        Repair-WzNetworkAdapter
    } -OnComplete {
        param($result)
        if (-not $result) { return }
        if ($result.Done -gt 0) {
            Add-WzAction -Area 'Reparatur' -Summary (Get-WzText 'tool.actionRenew')
        }
        Show-WzInfo -Title (Get-WzText 'tool.renewTitle') `
            -Message (Get-WzText 'tool.renewMessage' @{ anzahl = $result.Done })
    }
}

function Start-WzNetworkReset {
    $answer = Show-WzConfirm -Title (Get-WzText 'tool.resetTitle') `
        -Message (Get-WzText 'tool.resetMessage') `
        -Items @((Get-WzText 'tool.resetItem1'), (Get-WzText 'tool.resetItem2'), (Get-WzText 'tool.resetItem3'), (Get-WzText 'tool.resetItem4')) `
        -ConfirmText (Get-WzText 'tool.btnReset') -Danger
    if (-not $answer.Confirmed) { return }

    Invoke-WzTask -Name (Get-WzText 'tool.resetTitle') -ScriptBlock {
        Invoke-WzNetworkReset -Winsock -IpStack -FlushDns -ResetProxy
    } -OnComplete {
        param($result)
        if (-not $result) { return }
        if ($result.Done -gt 0) {
            Add-WzAction -Area 'Reparatur' -RebootRequired `
                -Summary (Get-WzText 'tool.actionReset')
        }
        Show-WzInfo -Title (Get-WzText 'tool.resetDoneTitle') `
            -Message (Get-WzText 'tool.resetDoneMessage' @{ anzahl = $result.Done })
    }
}

function Start-WzDnsChange {
    param([string]$Provider)

    $description = switch ($Provider) {
        'Cloudflare' { Get-WzText 'tool.dnsCloudflare' }
        'Quad9'      { Get-WzText 'tool.dnsQuad9' }
        'Google'     { Get-WzText 'tool.dnsGoogle' }
        default      { Get-WzText 'tool.dnsRouter' }
    }

    $answer = Show-WzConfirm -Title (Get-WzText 'tool.dnsDialogTitle' @{ anbieter = $Provider }) `
        -Message ("$description`n`n" + (Get-WzText 'tool.dnsMessage')) `
        -ConfirmText (Get-WzText 'tool.btnSwitch')
    if (-not $answer.Confirmed) { return }

    Invoke-WzTask -Name (Get-WzText 'tool.taskDns' @{ anbieter = $Provider }) -ArgumentList @($Provider) -ScriptBlock {
        param($provider)
        Set-WzDnsServers -Provider $provider
    } -OnComplete {
        param($result)
        if (-not $result) { return }
        if ($result.Changed -gt 0) {
            Add-WzAction -Area 'Reparatur' -Summary (Get-WzText 'tool.actionDns' @{ anbieter = $Provider }) `
                -Detail @($result.Adapters)
        }
        $message = Get-WzText 'tool.dnsChanged' @{ anzahl = $result.Changed }
        if ($result.PSObject.Properties['DohEnabled'] -and $result.DohEnabled) { $message += Get-WzText 'tool.dnsDohHint' }
        if ($result.BackupFile) { $message += Get-WzText 'tool.dnsBackupHint' }
        Show-WzInfo -Title (Get-WzText 'tool.dnsDoneTitle') -Message $message `
            -Items @(@($result.Adapters) + @($result.BackupFile | Where-Object { $_ }))
    }.GetNewClosure()
}

# --- Systemdateien & Datenträger ------------------------------------------

function Start-WzRepairTool {
    param([ValidateSet('sfc', 'dism', 'chkdsk')][string]$Kind)

    $config = switch ($Kind) {
        'sfc' {
            @{ Title = (Get-WzText 'diag.sfcTitle')
               Message = (Get-WzText 'diag.sfcMessage')
               Block = { Invoke-WzSfc } }
        }
        'dism' {
            @{ Title = (Get-WzText 'diag.dismTitle')
               Message = (Get-WzText 'diag.dismMessage')
               Block = { Invoke-WzDismRepair -Action RestoreHealth } }
        }
        'chkdsk' {
            @{ Title = (Get-WzText 'diag.chkdskTitle')
               Message = (Get-WzText 'diag.chkdskMessage')
               Block = { Invoke-WzChkdsk } }
        }
    }

    $answer = Show-WzConfirm -Title $config.Title -Message $config.Message -ConfirmText (Get-WzText 'diag.btnStart')
    if (-not $answer.Confirmed) { return }

    Invoke-WzTask -Name $config.Title -ScriptBlock $config.Block -OnComplete {
        param($result)
        if (-not $result) { return }
        if ($result.Success -and -not $syncHash.DryRun) {
            $needsReboot = [bool]($result.PSObject.Properties['RebootRequired'] -and $result.RebootRequired)
            Add-WzAction -Area 'Reparatur' -Summary "$($config.Title): $($result.Summary)" -RebootRequired:$needsReboot
        }
        Show-WzInfo -Title $config.Title -Message $result.Summary
    }.GetNewClosure()
}

# --- Windows Update und Drucker -------------------------------------------

function Start-WzUpdateReset {
    $answer = Show-WzConfirm -Title (Get-WzText 'tool.wuTitle') `
        -Message (Get-WzText 'tool.wuMessage') `
        -ConfirmText (Get-WzText 'tool.btnReset') -Danger
    if (-not $answer.Confirmed) { return }

    Invoke-WzTask -Name (Get-WzText 'tool.taskWu') -ScriptBlock {
        Repair-WzWindowsUpdate
    } -OnComplete {
        param($result)
        if (-not $result) { return }
        $message = if ($result.Success) {
            Get-WzText 'tool.wuOk'
        } else {
            Get-WzText 'tool.wuFail'
        }
        if ($result.Success) {
            Add-WzAction -Area 'Reparatur' -Summary (Get-WzText 'tool.actionWu')
        }
        Show-WzInfo -Title (Get-WzText 'tool.wuDoneTitle') -Message $message -Items @($result.Messages)
    }
}

function Start-WzSpoolerRepair {
    $answer = Show-WzConfirm -Title (Get-WzText 'tool.spoolerTitle') `
        -Message (Get-WzText 'tool.spoolerMessage') `
        -ConfirmText (Get-WzText 'tool.btnClear')
    if (-not $answer.Confirmed) { return }

    Invoke-WzTask -Name (Get-WzText 'tool.taskSpooler') -ScriptBlock {
        Repair-WzSpooler
    } -OnComplete {
        param($result)
        if (-not $result) { return }
        if ($result.Removed -gt 0) {
            Add-WzAction -Area 'Reparatur' `
                -Summary (Get-WzText 'tool.actionSpooler' @{ anzahl = $result.Removed })
        }
        Show-WzInfo -Title (Get-WzText 'tool.spoolerDoneTitle') `
            -Message (Get-WzText 'tool.spoolerDoneMessage' @{ anzahl = $result.Removed })
    }
}

function Start-WzTimeSync {
    Invoke-WzTask -Name (Get-WzText 'tool.taskTimeSync') -ScriptBlock {
        Sync-WzSystemTime
    } -OnComplete {
        param($result)
        if (-not $result) { return }
        if ($result.Success) {
            Add-WzAction -Area 'Reparatur' -Summary $result.Summary
        }
        Show-WzInfo -Title (Get-WzText 'tool.btnTimeSync') -Message $result.Summary
    }
}

function Start-WzFirmwareActivate {
    $answer = Show-WzConfirm -Title (Get-WzText 'tool.firmwareTitle') `
        -Message (Get-WzText 'tool.firmwareMessage') `
        -ConfirmText (Get-WzText 'tool.btnFirmwareGo')
    if (-not $answer.Confirmed) { return }

    Invoke-WzTask -Name (Get-WzText 'tool.firmwareTitle') -ScriptBlock {
        Invoke-WzFirmwareActivation
    } -OnComplete {
        param($result)
        if (-not $result) { return }
        if ($result.Activated) {
            Add-WzAction -Area 'Sicherheit' -Summary $result.Summary
        }
        Show-WzInfo -Title (Get-WzText 'tool.firmwareTitle') -Message $result.Summary
    }
}

function Start-WzRestorePoint {
    $answer = Show-WzConfirm -Title (Get-WzText 'tool.rpTitle') `
        -Message (Get-WzText 'tool.rpMessage') `
        -ConfirmText (Get-WzText 'tool.btnCreate')
    if (-not $answer.Confirmed) { return }

    Invoke-WzTask -Name (Get-WzText 'tool.taskRp') -ScriptBlock {
        New-WzRestorePoint -Description (Get-WzText 'tool.rpDescription')
    } -OnComplete {
        param($ok)
        if ($ok) { Add-WzAction -Area 'Sicherung' -Summary (Get-WzText 'tool.actionRp') }
        $message = if ($ok) {
            Get-WzText 'tool.rpOk'
        } else {
            Get-WzText 'tool.rpFail'
        }
        Show-WzInfo -Title (Get-WzText 'tool.rpDoneTitle') -Message $message
    }
}

function Start-WzStoreReset {
    $answer = Show-WzConfirm -Title (Get-WzText 'tool.storeResetTitle') `
        -Message (Get-WzText 'tool.storeResetMessage') `
        -ConfirmText (Get-WzText 'tool.btnReset')
    if (-not $answer.Confirmed) { return }

    Invoke-WzTask -Name (Get-WzText 'tool.storeResetTitle') -ScriptBlock {
        Reset-WzStoreCache
    } -OnComplete {
        param($result)
        if (-not $result) { return }
        if ($result.Success -and -not $syncHash.DryRun) {
            Add-WzAction -Area 'Reparatur' -Summary $result.Summary
        }
        Show-WzInfo -Title (Get-WzText 'tool.storeResetTitle') -Message $result.Summary
    }
}

function Start-WzIconCacheRepair {
    $answer = Show-WzConfirm -Title (Get-WzText 'tool.iconCacheTitle') `
        -Message (Get-WzText 'tool.iconCacheMessage') `
        -ConfirmText (Get-WzText 'tool.btnIconCacheGo')
    if (-not $answer.Confirmed) { return }

    Invoke-WzTask -Name (Get-WzText 'tool.iconCacheTitle') -ScriptBlock {
        Repair-WzIconCache
    } -OnComplete {
        param($result)
        if (-not $result) { return }
        if ($result.Success -and -not $syncHash.DryRun) {
            Add-WzAction -Area 'Reparatur' -Summary $result.Summary
        }
        Show-WzInfo -Title (Get-WzText 'tool.iconCacheTitle') -Message $result.Summary
    }
}

function Start-WzUefiReboot {
    $answer = Show-WzConfirm -Title (Get-WzText 'tool.uefiRebootTitle') `
        -Message (Get-WzText 'tool.uefiRebootMessage') `
        -ConfirmText (Get-WzText 'tool.btnUefiRebootGo') -Danger
    if (-not $answer.Confirmed) { return }

    Invoke-WzTask -Name (Get-WzText 'tool.uefiRebootTitle') -ScriptBlock {
        Invoke-WzReboot -ToFirmware
    } -OnComplete {
        param($result)
        if (-not $result) { return }
        if (-not $result.Success -or $syncHash.DryRun) {
            Show-WzInfo -Title (Get-WzText 'tool.uefiRebootTitle') -Message $result.Summary
        }
    }
}
