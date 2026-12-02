#!/usr/bin/env pwsh
$Top3 = (-split (Get-Content .\input.txt -Raw) | ForEach-Object { [int]$_ }) |
    Group-Object |
    Sort-Object @{e="Count";d=$true}, @{e={[int]$_.Name}} |
    Select-Object -First 3

$Part1 = 1
$Top3 | ForEach-Object { $Part1 *= [int]$_.Name }

$Part1