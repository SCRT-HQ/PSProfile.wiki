# Add-PSProfilePluginPath

## SYNOPSIS
Adds a PluginPath to your PSProfile to search for PSProfile plugins in during module load.

## SYNTAX

```
Add-PSProfilePluginPath [-Path] <String[]> [-NoRefresh] [-Save] [<CommonParameters>]
```

## DESCRIPTION
Adds a PluginPath to your PSProfile to search for PSProfile plugins in during module load.

## EXAMPLES

### EXAMPLE 1
```
Add-PSProfilePluginPath -Path ~\PSProfilePlugins -Save
```

Adds the folder ~\PSProfilePlugins to $PSProfile.PluginPaths and saves the configuration after updating.

### EXAMPLE 2
```
Add-PSProfilePluginPath C:\PSProfilePlugins -Verbose
```

Adds the path C:\PSProfilePlugins to your $PSProfile.PluginPaths, refreshes your PathDict but does not save.
Call Save-PSProfile after if satisfied with the results.

## PARAMETERS

### -Path
The path of the folder to add to your $PSProfile.PluginPaths.
This path should contain PSProfile.Plugins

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

### -NoRefresh
If $true, skips refreshing your PSProfile after updating plugin paths.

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
