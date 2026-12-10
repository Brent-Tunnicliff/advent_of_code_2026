// Copyright © 2026 Brent Tunnicliff <brent@tunnicliff.dev>

import AOCHelper
import Testing

@testable import AdventOfCode

struct Day09Tests {
    @Test(
        arguments: [
            (
                """
                ...#..
                ......
                F...F.
                L..7..
                ......
                ...#..
                """,
                290_521
            ),
            (
                """
                F-7
                |#|
                L-J
                """,
                50_104
            ),
            (
                """
                ..........
                .|.F..|...
                ..|....-..
                ...L.F-..J
                L...#...-.
                .....-...|
                ..7#L..|..
                |.........
                ..||..-.-.
                ..........
                """,
                1_853_455
            ),
        ] as [(input: String, expectedResult: Int)]
    )
    func testPart1(input: String, expectedResult: Int) {
        let challenge = Day09(data: input)
        #expect(challenge.part1() == expectedResult)
    }
}
