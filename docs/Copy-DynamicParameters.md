# Copy-DynamicParameters

## SYNOPSIS
Copies parameters from a file or function and returns a RuntimeDefinedParameterDictionary with the parameters replicated.
Used in DynamicParam blocks.

## SYNTAX

### File (Default)
```
Copy-DynamicParameters [-File] <String> [-ExcludeParameter <String[]>] [<CommonParameters>]
```

### Function
```
Copy-DynamicParameters -Function <String> [-ExcludeParameter <String[]>] [<CommonParameters>]
```

## DESCRIPTION
Copies parameters from a file or function and returns a RuntimeDefinedParameterDictionary with the parameters replicated.
Used in DynamicParam blocks.

## EXAMPLES

### EXAMPLE 1
```
function Start-Build {
```

\[CmdletBinding()\]
    Param ()
    DynamicParam {
        Copy-DynamicParameters -File ".\build.ps1"
    }
    Process {
        #Function logic
    }
}

Replicates the parameters from the build.ps1 script into the Start-Build function.

## PARAMETERS

### -File
The file to replicate parameters from.

```yaml
Type: String
Parameter Sets: File
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Function
The function to replicate parameters from.

```yaml
Type: String
Parameter Sets: Function
Aliases:

Required: True
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ExcludeParameter
The parameter or list of parameters to exclude from replicating into the returned Dictionary.

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: @()
Accept pipeline input: False
Accept wildcard characters: False
```

### CommonParameters
This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable, -InformationAction, -InformationVariable, -OutVariable, -OutBuffer, -PipelineVariable, -Verbose, -WarningAction, and -WarningVariable. For more information, see [about_CommonParameters](http://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

### System.Management.Automation.RuntimeDefinedParameterDictionary
## NOTES

## RELATED LINKS
