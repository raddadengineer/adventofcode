#!/usr/bin/env pwsh
# Advent of Code 2026 - Day 1, Part 2: Dusty Shed
# Goal: Find the three least common container IDs and multiply them together.

# Read the puzzle input and parse each whitespace-separated ID as an integer
$Bottom3 = (-split (Get-Content .\input.txt -Raw) | ForEach-Object { [int]$_ }) |
    # Count how many times each ID appears
    Group-Object |
    # Sort by frequency (lowest first), breaking ties numerically by ID
    Sort-Object @{e="Count";d=$false}, @{e={[int]$_.Name}} |
    # Keep only the three least common IDs
    Select-Object -First 3

# Multiply the three least common IDs together
$Part2 = 1
$Bottom3 | ForEach-Object { $Part2 *= [int]$_.Name }

$Part2