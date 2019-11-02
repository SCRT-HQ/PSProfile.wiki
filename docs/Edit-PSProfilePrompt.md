# Edit-PSProfilePrompt

## SYNOPSIS
Enables editing the prompt from the desired editor.
Once temporary file is saved, the prompt is updated in $PSProfile.Prompts.

## SYNTAX

```
Edit-PSProfilePrompt [-WithInsiders] [-Save] [<CommonParameters>]
```

## DESCRIPTION
Enables editing the prompt from the desired editor.
Once temporary file is saved, the prompt is updated in $PSProfile.Prompts.

## EXAMPLES

### EXAMPLE 1
```
Edit-PSProfilePrompt
```

Opens the current prompt as a temporary file in Visual Studio Code to edit.
Once the file is saved and closed, the active prompt is updated with the changes.

## PARAMETERS

### -WithInsiders
If $true, looks for VS Code Insiders to load.
If $true and code-insiders cannot be found, opens the file using VS Code stable.
If $false, opens the file using VS Code stable.
Defaults to $false.

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases: insiders, wi

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -Save
If $true, saves prompt back to your PSProfile after updating.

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
