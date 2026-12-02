// Copyright © 2024 Brent Tunnicliff <brent@tunnicliff.dev>

import AOCHelper
import Algorithms

struct Day01: AdventDay {
    let data: String

    var entities: [Int] {
        data.split(separator: "\n")
            .compactMap {
                Int($0)
            }
    }

    func part1() -> Int {
        multiplyFirstThree(
            of: getIdCounts().sorted {
                $0.value > $1.value
            }
        )
    }

    func part2() -> Int {
        multiplyFirstThree(
            of: getIdCounts().sorted {
                $0.value < $1.value
            }
        )
    }

    private func getIdCounts() -> [Int: Int] {
        var idCounts: [Int: Int] = [:]

        for id in entities {
            idCounts[id] = (idCounts[id] ?? 0) + 1
        }

        return idCounts
    }

    private func multiplyFirstThree(of values: [(key: Int, value: Int)]) -> Int {
        // We assume there is always more than 3 present, so no safety checks.
        values[0].key * values[1].key * values[2].key
    }
}
