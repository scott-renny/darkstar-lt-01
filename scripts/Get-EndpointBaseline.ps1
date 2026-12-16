# Read-only Windows endpoint baseline; runtime validation pending.
# Output is intentionally limited to software availability and security status.
[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
function Get-Check {
    param([scriptblock]$Check)
    try { & $Check } catch { 'Unknown (unavailable or insufficient permission)' }
}
[pscustomobject]@{
    PowerShellVersion = $PSVersionTable.PSVersion.ToString()
    WingetAvailable = [bool](Get-Command winget -ErrorAction SilentlyContinue)
    DockerAvailable = [bool](Get-Command docker -ErrorAction SilentlyContinue)
    WslAvailable = [bool](Get-Command wsl -ErrorAction SilentlyContinue)
    SecureBoot = Get-Check { Confirm-SecureBootUEFI }
    Firewall = Get-Check { @(Get-NetFirewallProfile | Select-Object Name, Enabled) }
    Defender = Get-Check { Get-MpComputerStatus | Select-Object AntivirusEnabled, RealTimeProtectionEnabled }
} | ConvertTo-Json -Depth 4
