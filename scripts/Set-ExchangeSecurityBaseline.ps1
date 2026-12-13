<#
.SYNOPSIS
Checks and applies AkinCloud Exchange security baseline controls.
.DESCRIPTION
Blocks automatic external forwarding in the default outbound spam policy and
reports anti-phishing, anti-spam, Safe Links, and Safe Attachments policies.
.EXAMPLE
./Set-ExchangeSecurityBaseline.ps1 -WhatIf
#>
[CmdletBinding(SupportsShouldProcess)]
param([string]$OutboundPolicyName = 'Default')

Connect-ExchangeOnline -ShowBanner:$false

$policy = Get-HostedOutboundSpamFilterPolicy -Identity $OutboundPolicyName
Write-Host "Current AutoForwardingMode: $($policy.AutoForwardingMode)"

if ($policy.AutoForwardingMode -ne 'Off' -and $PSCmdlet.ShouldProcess($OutboundPolicyName, 'Block automatic external forwarding')) {
    Set-HostedOutboundSpamFilterPolicy -Identity $OutboundPolicyName -AutoForwardingMode Off
    Write-Host 'Automatic external forwarding blocked.'
}

Get-AntiPhishPolicy | Select-Object Name, Enabled, EnableTargetedUserProtection, EnableMailboxIntelligence
Get-HostedContentFilterPolicy | Select-Object Name, SpamAction, HighConfidenceSpamAction, PhishSpamAction, HighConfidencePhishAction
Get-SafeLinksPolicy | Select-Object Name, IsEnabled, EnableSafeLinksForTeams, TrackClicks
Get-SafeAttachmentPolicy | Select-Object Name, Enable, Action
