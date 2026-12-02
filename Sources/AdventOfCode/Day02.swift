// Copyright © 2026 Brent Tunnicliff <brent@tunnicliff.dev>

import AOCHelper
import Algorithms

struct Day02: AdventDay {
    let data: String

    var instructions: [Character] {
        Array(data.trimmingWhitespaces())
    }

    let order: [Character] = ["r", "o", "y", "g", "b", "v"]

    func part1() -> Int {
        var cache: [Key: Int] = [:]
        var currentPosition: Character = order[0]
        var result = 0

        for nextPosition in instructions {
            defer {
                currentPosition = nextPosition
            }

            let cacheKey = Key(from: currentPosition, to: nextPosition)
            if let cachedValue = cache[cacheKey] {
                result += cachedValue
                continue
            }

            let resultIncrement = calculateDistance(from: currentPosition, to: nextPosition)
            cache[cacheKey] = resultIncrement
            result += resultIncrement
        }

        return result
    }

    func part2() -> Int {
        var instructionCounts: [Character: Int] = [:]
        for nextPosition in instructions {
            instructionCounts[nextPosition] = (instructionCounts[nextPosition] ?? 0) + 1
        }

        var currentPosition: Character = order[0]
        var result = 0

        if let initialCount = instructionCounts[currentPosition] {
            result += initialCount * order.count
        }

        // After the first value, the next longest distance is the end of the order, so just reversing to simplify.
        // e.g. [r, o, y, g, b, v] -> [r, v, b, g, y, o]
        for nextCharacter in order.dropFirst().reversed() {
            guard let countMatchingCurrent = instructionCounts[nextCharacter] else {
                continue
            }

            let initialDistance = calculateDistance(from: currentPosition, to: nextCharacter)
            result += initialDistance + ((countMatchingCurrent - 1) * order.count)
            currentPosition = nextCharacter
        }

        return result
    }

    private func getIndex(of position: Character, in values: [Character]) -> Int {
        guard let index = values.firstIndex(of: position) else {
            fatalError("Unexpected position '\(position)'")
        }

        return index
    }

    private struct Key: Hashable {
        let from: Character
        let to: Character
    }

    private func calculateDistance(from: Character, to: Character) -> Int {
        let currentIndex = getIndex(of: from, in: order)
        let nextIndex = getIndex(of: to, in: order)

        return if currentIndex == nextIndex {
            order.count
        } else if currentIndex < nextIndex {
            nextIndex - currentIndex
        } else {
            order.count - currentIndex + nextIndex
        }
    }
}
