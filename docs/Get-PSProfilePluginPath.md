# Get-PSProfilePluginPath

## SYNOPSIS
Gets a plugin path from $PSProfile.PluginPaths.

## SYNTAX

```
Get-PSProfilePluginPath [[-Path] <String[]>] [<CommonParameters>]
```

## DESCRIPTION
Gets a plugin path from $PSProfile.PluginPaths.

## EXAMPLES

### EXAMPLE 1
```
Get-PSProfilePluginPath -Path E:\MyPSProfilePlugins
```

Gets the path 'E:\MyPSProfilePlugins' from $PSProfile.PluginPaths

### EXAMPLE 2
```
Get-PSProfilePluginPath
```

Gets the list of plugin paths from $PSProfile.PluginPaths

## PARAMETERS

### -Path
The plugin path to get from $PSProfile.PluginPaths.

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: 1
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### CommonParameters
This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable, -InformationAction, -InformationVariable, -OutVariable, -OutBuffer, -PipelineVariable, -Verbose, -WarningAction, and -WarningVariable. For more information, see [about_CommonParameters](http://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

## RELATED LINKS
