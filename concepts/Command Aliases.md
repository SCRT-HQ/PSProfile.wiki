## Synopsis

An overview of the Command Alias concept in PSProfile.

## Description

Command Aliases are stored as a hashtable in the PSProfile object
property `$PSProfile.CommandAliases`.

Keys stored in this hashtable will be set as aliases via New-Alias
targeting the corresponding value.

Command Aliases will be set during PSProfile import.

### Commands

* [`Add-PSProfileCommandAlias`](Add-PSProfileCommandAlias)

Adds a new Command Alias to your PSProfile.

* [`Get-PSProfileCommandAlias`](Get-PSProfileCommandAlias)

Gets a Command Alias or the list of Command Aliases from
your PSProfile configuration.

* [`Remove-PSProfileCommandAlias`](Remove-PSProfileCommandAlias)

Removes a Command Alias from your PSProfile.
