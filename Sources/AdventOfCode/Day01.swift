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
        var idCounts: [Int: Int] = [:]

        for id in entities {
            idCounts[id] = (idCounts[id] ?? 0) + 1
        }

        let idsSortedByCount = idCounts.sorted {
            $0.value > $1.value
        }

        return idsSortedByCount[0].key * idsSortedByCount[1].key * idsSortedByCount[2].key
    }

//    func part2() -> Int {
//
//    }
}
