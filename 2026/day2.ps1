#!/usr/bin/env pwsh
$Bottom3 = (-split (Get-Content .\input.txt -Raw) | ForEach-Object { [int]$_ }) |
    Group-Object |
    Sort-Object @{e="Count";d=$false}, @{e={[int]$_.Name}} |
    Select-Object -First 3

$Part2 = 1
$Bottom3 | ForEach-Object { $Part2 *= [int]$_.Name }

$Part2