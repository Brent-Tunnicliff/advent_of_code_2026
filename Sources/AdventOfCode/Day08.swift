// Copyright © 2026 Brent Tunnicliff <brent@tunnicliff.dev>

import AOCHelper
import Algorithms
import SwiftPriorityQueue

struct Day08: AdventDay {
    let data: String

    private var input: (seed: String, start: Int, length: Int) {
        let rows = data.split(separator: "\n")
        precondition(rows.count == 3)
        let seed = rows[0].trimmingPrefix("Seed: ").toString()
        let start = rows[1].trimmingPrefix("Password start: ").toInt()
        let length = rows[2].trimmingPrefix("Password length: ").toInt()
        return (seed, start, length)
    }

    // Part 1 should be simple enough to just build the whole string.
    // I assume that won't work for part 2, but will keep it simple for now and adjust as needed.
    func part1() -> String {
        let (seed, start, length) = input
        let requiredLength = start + length

        var extendedSeed = seed
        var step = 1
        while extendedSeed.count < requiredLength {
            let startIndex = extendedSeed.index(extendedSeed.startIndex, offsetBy: step - 1)
            var newValues: [Character] = []
            for offset in 0..<step {
                newValues.append(
                    extendedSeed[extendedSeed.index(startIndex, offsetBy: offset)]
                )
            }

            extendedSeed += newValues.reversed()
            step += 1
        }

        precondition(extendedSeed.count >= requiredLength)
        var index = extendedSeed.index(extendedSeed.startIndex, offsetBy: start - 1)
        var result: [Character] = []
        while result.count < length {
            result.append(extendedSeed[index])
            index = extendedSeed.index(after: index)
        }

        return String(result)
    }

    // func part2() -> Int {}
}
