[CmdletBinding()]
Param (
    $IncludeConcepts = $true,
    $GitPush = $true
)

Write-Host "`nWiki root: $PSScriptRoot"
Set-Location $PSScriptRoot
$ModuleName = (Split-Path $PSScriptRoot -Leaf) -replace '\.wiki$'
Write-Host "Module: $ModuleName"
$segmentPath = Join-Path $PSScriptRoot 'segments'
$modulePath = [System.IO.Path]::Combine($PSScriptRoot,'..',$ModuleName)

git pull -f
$strings = @()
$strings += Get-Content (Join-Path $segmentPath 'SidebarHeader.md')

if ($IncludeConcepts) {
    $conceptPath = Join-Path $PSScriptRoot 'concepts'
    if (-not (Test-Path $conceptPath)) {
        New-Item -ItemType Directory $conceptPath -Force
    }
    $strings += ""
    $strings += '# Concepts'
    $strings += ""
    Get-ChildItem (Resolve-Path "$modulePath\$ModuleName\Public").Path -Directory | ForEach-Object {
        $mdPath = Join-Path $conceptPath "$($_.BaseName).md"
        $aboutPath = [System.IO.Path]::Combine($modulePath,$ModuleName,"en-US","about_PSProfile_$($_.BaseName -replace ' ','_').help.txt")
        $conceptContent = if (Test-Path $aboutPath) {
            Get-Content $aboutPath | Select-Object -Skip 3 | ForEach-Object {
                $_ -replace '^SHORT DESCRIPTION',"## Synopsis`n" -replace '^LONG DESCRIPTION',"## Description`n" -replace '^COMMANDS',"## Commands`n" -replace '^\s+\*','*' -replace '^\* `(.*)`',"* [```$1``](`$1)`n" -replace '^\s{4,8}',''
            }
        }
        else {
            ''
        }
        $conceptContent | Set-Content $mdPath -Force
        $strings += "* [$($_.BaseName)]($($_.BaseName -replace ' ','-'))"
    }
}

Get-ChildItem (Join-Path $PSScriptRoot "docs") | Remove-Item -Force

if ($null -eq (Get-Module platyPS* -ListAvailable)) {
    Install-Module platyPS -Repository PSGallery -Scope CurrentUser -AllowClobber
}
Import-Module platyPS -Force
Get-Module $ModuleName | Remove-Module -Force -ErrorAction SilentlyContinue

Push-Location $modulePath

$prev = $env:NoNugetRestore
$env:NoNugetRestore = 'True'
. .\Build.ps1
$env:NoNugetRestore = $prev

Import-Module "$modulePath\BuildOutput\$ModuleName"

Pop-Location

New-MarkdownHelp -Command (Get-Module $ModuleName).ExportedFunctions.Keys -OutputFolder (Join-Path $PSScriptRoot 'docs') -NoMetadata -Force -Verbose

$strings += ""
$strings += '# Function Help'
$strings += ""

Get-ChildItem (Resolve-Path "$modulePath\$ModuleName\Public").Path -Directory | Sort-Object Name | ForEach-Object {
    $strings += "### $($_.BaseName)"
    $strings += ""
    foreach ($function in (Get-ChildItem $_.FullName | Select-Object -ExpandProperty BaseName | Sort-Object)) {
        $strings += "* [$function]($function)"
    }
    $strings += ""
}

$strings += '# Badges'
$strings += ""

$strings += Get-Content (Join-Path $segmentPath 'Badges.md')

Set-Content -Path (Join-Path $PSScriptRoot "_Sidebar.md") -Value $strings -Force

if ($GitPush) {
    git add .
    git commit -m "updated docs and sidebar @ $(Get-Date -Format "o")"
    git push
}
