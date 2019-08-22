## Synopsis

An overview of the Meta functions in PSProfile.

## Description

PSProfile Meta functions exist to provide additional information
about PSProfile itself.

### Commands

* [`Get-PSProfileCommand`](Get-PSProfileCommand)

Gets a command or the list of commands directly included with
PSProfile, excluding any that may have been added from
external scripts or plugins invoked during PSProfile load.

* [`Get-PSProfileImportedCommands`](Get-PSProfileImportedCommands)

Gets a command or the list of commands loaded into the session
by PSProfile that are not directly part of PSProfile itself.

* [`Get-PSProfileLog`](Get-PSProfileLog)

Gets the `$PSProfile.Log` for inspection towards what events
may be taking longer than expected during your PSProfile load.
