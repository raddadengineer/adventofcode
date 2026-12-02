#!/usr/bin/env pwsh
# Advent of Code 2026 - Day 1, Part 1: Dusty Shed
# Goal: Find the three most common container IDs and multiply them together.

# Read the puzzle input and parse each whitespace-separated ID as an integer
$Top3 = (-split (Get-Content .\input.txt -Raw) | ForEach-Object { [int]$_ }) |
    # Count how many times each ID appears
    Group-Object |
    # Sort by frequency (highest first), breaking ties numerically by ID
    Sort-Object @{e="Count";d=$true}, @{e={[int]$_.Name}} |
    # Keep only the three most common IDs
    Select-Object -First 3

# Multiply the three most common IDs together
$Part1 = 1
$Top3 | ForEach-Object { $Part1 *= [int]$_.Name }

$Part1