# Confirm-ScriptIsValid

## SYNOPSIS
Uses the PSParser to check for any errors in a script file.

## SYNTAX

```
Confirm-ScriptIsValid [-Path] <String[]> [<CommonParameters>]
```

## DESCRIPTION
Uses the PSParser to check for any errors in a script file.

## EXAMPLES

### EXAMPLE 1
```
Confirm-ScriptIsValid MyScript.ps1
```

### EXAMPLE 2
```
Get-ChildItem .\Scripts | Confirm-ScriptIsValid
```

## PARAMETERS

### -Path
The path of the script to check for errors.

```yaml
Type: String[]
Parameter Sets: (All)
Aliases: FullName

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### CommonParameters
This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable, -InformationAction, -InformationVariable, -OutVariable, -OutBuffer, -PipelineVariable, -Verbose, -WarningAction, and -WarningVariable. For more information, see [about_CommonParameters](http://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

## RELATED LINKS
