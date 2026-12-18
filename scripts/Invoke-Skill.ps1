<#
.SYNOPSIS
PowerShell runner for standalone skill repository str-unit-economics-ltv-cac-payback.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/str-unit-economics-ltv-cac-payback'
)

$ErrorActionPreference = 'Stop'
$SkillId = '384'
$SkillSlug = 'str-unit-economics-ltv-cac-payback'
$RepoUrl = 'https://github.com/vbc-official/str-unit-economics-ltv-cac-payback.git'

$RequiredInputs = @(
    @{ Field = 'S&M Expense Breakdown'; Detail = 'Fully burdened SDR/AE/marketing salaries, commissions, ad spend, events, and GTM tools.' },
    @{ Field = 'Cohort Acquisition Counts'; Detail = 'New paying customers acquired per month by channel and segment.' },
    @{ Field = 'ARPA & Gross Margin'; Detail = 'Average revenue per account and true SaaS/product gross margin %.' },
    @{ Field = 'Churn & Retention Curve'; Detail = 'Monthly logo or revenue churn rate and empirical cohort survival data.' }
)
$Checklist = @(
    'Channel-level fully loaded CAC and marginal CAC breakdown',
    'Gross-margin-adjusted LTV, LTV/CAC, and Payback Months table',
    'Paid vs organic disaggregation audit',
    'GTM budget reallocation recommendations by payback tier'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Auditing Unit Economics (Contribution Margin, LTV/CAC, and Payback)'
            Category = 'Startup, SaaS & Business Finance'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
