# Enable-PSProfileInitScript

## SYNOPSIS
Enables a disabled InitScript in $PSProfile.InitScripts.

## SYNTAX

```
Enable-PSProfileInitScript [-Name] <String[]> [-Save] [<CommonParameters>]
```

## DESCRIPTION
Enables a disabled InitScript in $PSProfile.InitScripts.

## EXAMPLES

### EXAMPLE 1
```
Enable-PSProfileInitScript -Name PSReadlineSettings,DevOpsTools
```

Enables the InitScripts 'PSReadlineSettings' and 'DevOpsTools' in $PSProfile.InitScripts.

## PARAMETERS

### -Name
The name of the InitScript to enable in $PSProfile.InitScripts.

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### -Save
If $true, saves the updated PSProfile after updating.

```yaml
Type: SwitchParameter
Parameter Sets: (All)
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
