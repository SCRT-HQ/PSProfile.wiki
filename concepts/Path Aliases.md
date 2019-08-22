## SHORT DESCRIPTION

An overview of the Path Alias concept in PSProfile.

## LONG DESCRIPTION

Path Aliases are stored as a hashtable in the PSProfile object
property [`$PSProfile.PathAliases`]($PSProfile.PathAliases)
.

Keys stored in this hashtable will be used as short aliases for
the Helper function [`Get-PathAlias`](Get-PathAlias)
 in prompts.

## COMMANDS

* [`Add-PSProfilePathAlias`](Add-PSProfilePathAlias)

Adds a new Path Alias to your PSProfile.

* [`Get-PSProfilePathAlias`](Get-PSProfilePathAlias)

Gets a Path Alias or the list of Path Aliases from
your PSProfile configuration.

* [`Remove-PSProfilePathAlias`](Remove-PSProfilePathAlias)

Removes a Path Alias from your PSProfile.
