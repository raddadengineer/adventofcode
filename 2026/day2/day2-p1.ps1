#!/usr/bin/env pwsh
# Advent of Code 2026 - Day 2, Part 1: Fulminating Farmland
# Goal: Calculate the total distance a robot travels along a repeating "roygbv" waypoint track, starting at red (r) and always moving forward to the next target color.

# Repeating 6-color waypoint cycle: r(0), o(1), y(2), g(3), b(4), v(5)
$Order = "roygbv"
$Program = (Get-Content .\input.txt -Raw).Trim()

# Robot starts on the first red waypoint (index 0)
$Pos = 0
$Dist = 0

foreach ($Ch in $Program.ToCharArray()) {
    # Find the cycle index of the next target color
    $Target = $Order.IndexOf($Ch)
    
    # Calculate forward steps to reach the target color
    $Step = ($Target - $Pos + 6) % 6
    # Moving to the same color requires a full 6-waypoint cycle forward
    if ($Step -eq 0) { $Step = 6 }
    
    $Dist += $Step
    $Pos = $Target
}

$Dist