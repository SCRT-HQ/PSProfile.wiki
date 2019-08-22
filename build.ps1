$wikiRoot = Get-Item $PSScriptRoot
Write-Host "`nWiki root: $PSScriptRoot"
Set-Location $PSScriptRoot
$ModuleName = (Split-Path $PSScriptRoot -Leaf) -replace '\.wiki$'
Write-Host "Module: $ModuleName"
$segmentPath = Join-Path $PSScriptRoot 'segments'
$modulePath = [System.IO.Path]::Combine($PSScriptRoot,'..',$ModuleName)

git pull -f
$strings = @()
$strings += Get-Content (Join-Path $segmentPath 'SidebarHeader.md')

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

$strings += '# Function Help'

Get-ChildItem (Resolve-Path "$modulePath\$ModuleName\Public").Path -Directory | Sort-Object Name | ForEach-Object {
    $strings += "### $($_.BaseName)"
    foreach ($function in (Get-ChildItem $_.FullName | Select-Object -ExpandProperty BaseName | Sort-Object)) {
        $strings += "* [$function]($function)"
    }
    $strings += ""
}

$strings += '# Badges'

$strings += Get-Content (Join-Path $segmentPath 'Badges.md')

Set-Content -Path (Join-Path $PSScriptRoot "_Sidebar.md") -Value $strings -Force

git add .
git commit -m "updated docs and sidebar @ $(Get-Date -Format "o")"
git push
