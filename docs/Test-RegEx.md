# Test-RegEx

## SYNOPSIS
Tests a RegEx pattern against a string and returns the results.

## SYNTAX

```
Test-RegEx [-Pattern] <Regex> [-String] <String[]> [<CommonParameters>]
```

## DESCRIPTION
Tests a RegEx pattern against a string and returns the results.

## EXAMPLES

### EXAMPLE 1
```
Test-RegEx -Pattern '^\w+' -String 'no spaces','  spaces in front'
```

Matched Pattern Matches String
------- ------- ------- ------
   True ^\w+    {no}    no spaces
  False ^\w+              spaces in front

## PARAMETERS

### -Pattern
The RegEx pattern to test against the string.

```yaml
Type: Regex
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -String
The string to test.

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 2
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
