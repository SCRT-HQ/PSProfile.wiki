# Edit-PSProfileInitScript

## SYNOPSIS
Edit an InitScript from $PSProfile.InitScripts in Visual Studio Code.

## SYNTAX

```
Edit-PSProfileInitScript [-Name] <String[]> [-Save] [<CommonParameters>]
```

## DESCRIPTION
Edit an InitScript from $PSProfile.InitScripts in Visual Studio Code.

## EXAMPLES

### EXAMPLE 1
```
Remove-PSProfileInitScript -Name PSReadlineSettings,DevOpsTools
```

Removes the InitScripts 'PSReadlineSettings' and 'DevOpsTools' from $PSProfile.InitScripts.

## PARAMETERS

### -Name
The name of the InitScript to edit from $PSProfile.InitScripts.

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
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
