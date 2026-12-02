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

            let currentIndex = getIndex(of: currentPosition, in: order)
            let nextIndex = getIndex(of: nextPosition, in: order)

            let resultIncrement: Int
            if currentIndex == nextIndex {
                resultIncrement = order.count
            } else if currentIndex < nextIndex {
                resultIncrement = nextIndex - currentIndex
            } else {
                resultIncrement = order.count - currentIndex + nextIndex
            }

            cache[cacheKey] = resultIncrement
            result += resultIncrement
        }

        return result
    }

    // func part2() -> Int {}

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
}
