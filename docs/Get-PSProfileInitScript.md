# Get-PSProfileInitScript

## SYNOPSIS
Gets an InitScript from $PSProfile.InitScripts.

## SYNTAX

### Name (Default)
```
Get-PSProfileInitScript [[-Name] <String[]>] [<CommonParameters>]
```

### Full
```
Get-PSProfileInitScript [-Full] [<CommonParameters>]
```

## DESCRIPTION
Gets an InitScript from $PSProfile.InitScripts.

## EXAMPLES

### EXAMPLE 1
```
Get-PSProfileInitScript -Name PSReadlineSettings,DevOpsTools
```

Returns the information for the InitScripts 'PSReadlineSettings' and 'DevOpsTools' from $PSProfile.InitScripts

### EXAMPLE 2
```
Get-PSProfileInitScript -Full
```

Gets the compiled InitScript from $PSProfile.InitScripts.
This only includes Enabled InitScripts.

## PARAMETERS

### -Name
The name of the InitScript to get from $PSProfile.InitScripts.

```yaml
Type: String[]
Parameter Sets: Name
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Full
If $true, gets the compiled InitScript from $PSProfile.InitScripts.
This only includes Enabled InitScripts.
Each InitScript includes the name in a comment at the top of it for easy identification.

```yaml
Type: SwitchParameter
Parameter Sets: Full
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### CommonParameters
This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable, -InformationAction, -InformationVariable, -OutVariable, -OutBuffer, -PipelineVariable, -Verbose, -WarningAction, and -WarningVariable. For more information, see [about_CommonParameters](http://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

## RELATED LINKS
