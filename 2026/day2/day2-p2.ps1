#!/usr/bin/env pwsh
# Advent of Code 2026 - Day 2, Part 2: Fulminating Farmland
# Goal: Rearrange the existing program instructions so that at every step,the robot chooses whichever remaining color moves it the furthest forward.

# Repeating 6-color waypoint cycle: r(0), o(1), y(2), g(3), b(4), v(5)
$Order = "roygbv"
$Program = (Get-Content .\input.txt -Raw).Trim()

# Tally how many instructions of each color are available in the program
$Counts = @{}
foreach ($Ch in $Program.ToCharArray()) {
    $Counts[$Ch] = [int]$Counts[$Ch] + 1
}

# Robot starts on a red waypoint (index 0)
$Pos = 0
$TotalDist = 0
$Remaining = $Program.Length

while ($Remaining -gt 0) {
    $BestTarget = -1
    $BestDist = -1

    # Evaluate every color in the cycle to find the available one that gives the longest jump
    for ($Target = 0; $Target -lt 6; $Target++) {
        $Ch = $Order[$Target]
        if ($Counts[$Ch] -gt 0) {
            # Calculate forward distance from current position to this candidate color
            $D = ($Target - $Pos + 6) % 6
            if ($D -eq 0) { $D = 6 }
            
            # Keep track of the color that maximizes travel distance
            if ($D -gt $BestDist) {
                $BestDist = $D
                $BestTarget = $Target
            }
        }
    }

    # Execute the longest available move and consume that instruction
    $TotalDist += $BestDist
    $Counts[$Order[$BestTarget]]--
    $Pos = $BestTarget
    $Remaining--
}

$TotalDist