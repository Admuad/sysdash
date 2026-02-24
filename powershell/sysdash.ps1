<#
.SYNOPSIS
    SysDash - PowerShell Version
.DESCRIPTION
    A beautiful system resource monitor dashboard
.NOTES
    Requires PowerShell 5.1+
#>

$ErrorActionPreference = "Stop"

# ANSI Color Codes (PowerShell 7+ or Windows Terminal)
$Colors = @{
    Reset       = "`e[0m"
    BrightWhite = "`e[97m"
    BrightGreen = "`e[92m"
    BrightBlue  = "`e[94m"
    BrightCyan  = "`e[96m"
    BrightRed   = "`e[91m"
    BrightYellow= "`e[93m"
    Dim         = "`e[2m"
    Bold        = "`e[1m"
    Green       = "`e[32m"
    White       = "`e[37m"
    Black       = "`e[30m"
}

function Get-SystemStats {
    $cpuUsage = (Get-CimInstance Win32_Processor).LoadPercentage
    $memory = Get-CimInstance Win32_OperatingSystem
    $memoryUsed = $memory.TotalVisibleMemorySize - $memory.FreePhysicalMemory
    $memoryTotal = $memory.TotalVisibleMemorySize
    $memoryPercent = ($memoryUsed / $memoryTotal) * 100
    $processCount = (Get-Process).Count
    $timestamp = Get-Date

    return @{
        CPUUsage = $cpuUsage
        MemoryUsed = $memoryUsed
        MemoryTotal = $memoryTotal
        MemoryPercent = $memoryPercent
        ProcessCount = $processCount
        Timestamp = $timestamp
    }
}

function Format-Bytes {
    param([long]$Bytes)

    $GB = 1GB
    $MB = 1MB

    if ($Bytes -ge $GB) {
        return "{0:N2} GB" -f ($Bytes / $GB)
    }
    elseif ($Bytes -ge $MB) {
        return "{0:N2} MB" -f ($Bytes / $MB)
    }
    else {
        return "{0:N2} KB" -f ($Bytes / 1KB)
    }
}

function Draw-Bar {
    param([float]$Percentage, [int]$Width = 35)

    $filled = [int]($Percentage / 100 * $Width)
    $empty = $Width - $filled
    $bar = "█" * $filled
    $space = "░" * $empty

    if ($Percentage -lt 50) {
        return "$($Colors.BrightGreen)$bar$($Colors.Dim)$space$($Colors.Reset)"
    }
    elseif ($Percentage -lt 75) {
        return "$($Colors.BrightYellow)$bar$($Colors.Dim)$space$($Colors.Reset)"
    }
    else {
        return "$($Colors.BrightRed)$bar$($Colors.Dim)$space$($Colors.Reset)"
    }
}

function Clear-Screen {
    Clear-Host
}

function Draw-Dashboard {
    param([hashtable]$Stats)

    $width = 45

    Write-Host "$($Colors.Dim)┌$('─' * $width)┐"
    Write-Host "$($Colors.Dim)│$(' ' * $width)│"
    Write-Host "$($Colors.Dim)│$($Colors.Bold)$($Colors.BrightGreen)  SYSDASH  $($Colors.Reset)$($Colors.Dim)$(' ' * ($width - 10))│"
    Write-Host "$($Colors.Dim)│$($Stats.Timestamp.ToString('yyyy-MM-dd HH:mm:ss'))$(' ' * ($width - 19))│"
    Write-Host "$($Colors.Dim)│$(' ' * $width)│"
    Write-Host "$($Colors.Dim)└$('─' * $width)┐"

    # CPU Section
    Write-Host "$($Colors.Dim) │"
    Write-Host "$($Colors.Dim) │$($Colors.Bold)$($Colors.BrightWhite)  CPU USAGE$($Colors.Reset)"
    Write-Host "$((Get-Bar -Percentage $Stats.CPUUsage)) $($Colors.BrightGreen)$($Stats.CPUUsage.ToString('0.0'))%$($Colors.Reset)"
    Write-Host "$($Colors.Dim) │"

    # Memory Section
    Write-Host "$($Colors.Dim) │"
    Write-Host "$($Colors.Dim) │$($Colors.Bold)$($Colors.BrightWhite)  MEMORY USAGE$($Colors.Reset)"
    Write-Host "$((Get-Bar -Percentage $Stats.MemoryPercent)) $($Colors.BrightBlue)$($Stats.MemoryPercent.ToString('0.0'))%$($Colors.Reset)"
    Write-Host "$($Colors.Dim) │  $((Format-Bytes -Bytes $Stats.MemoryUsed)) / $((Format-Bytes -Bytes $Stats.MemoryTotal))"
    Write-Host "$($Colors.Dim) │"

    # System Info
    Write-Host "$($Colors.Dim) │"
    Write-Host "$($Colors.Dim) │$($Colors.Bold)$($Colors.BrightWhite)  SYSTEM INFO$($Colors.Reset)"
    Write-Host "$($Colors.Dim) │  Running Processes: $($Colors.White)$($Stats.ProcessCount)$($Colors.Reset)"
    Write-Host "$($Colors.Dim) │  Current Time: $($Colors.White)$($Stats.Timestamp.ToString('HH:mm:ss'))$($Colors.Reset)"
    Write-Host "$($Colors.Dim) │"

    # Footer
    Write-Host "$($Colors.Dim) └$('─' * $width)┘"
    Write-Host ""
    Write-Host "  Press $($Colors.White)q$($Colors.Reset) to quit"
    Write-Host "  Press $($Colors.White)r$($Colors.Reset) to refresh"
    Write-Host "  Press $($Colors.White)Esc$($Colors.Reset) to quit"
}

function Main {
    # Check if Windows Terminal or PowerShell 7+
    $isPS7 = $PSVersionTable.PSVersion.Major -ge 7

    if (-not $isPS7) {
        Write-Host "Warning: ANSI colors work best in PowerShell 7+ or Windows Terminal" -ForegroundColor Yellow
        Write-Host "Press Enter to continue..."
        Read-Host
    }

    $running = $true
    $refreshInterval = 1.0

    while ($running) {
        $stats = Get-SystemStats
        Clear-Screen
        Draw-Dashboard -Stats $stats

        # Check for key press (non-blocking)
        if ([Console]::KeyAvailable) {
            $key = [Console]::ReadKey($true)
            if ($key.Key -eq 'q' -or $key.Key -eq 'Escape') {
                $running = $false
            }
            elseif ($key.Key -eq 'r') {
                continue
            }
        }

        Start-Sleep -Milliseconds ($refreshInterval * 1000)
    }

    Write-Host ""
    Write-Host "$($Colors.BrightGreen)✓ System Monitor Stopped$($Colors.Reset)"
    Write-Host "$($Colors.White)  Thanks for using SysDash!$($Colors.Reset)"
}

# Run main function
try {
    Main
}
catch {
    Write-Host ""
    Write-Host "Error: $_" -ForegroundColor Red
    exit 1
}
