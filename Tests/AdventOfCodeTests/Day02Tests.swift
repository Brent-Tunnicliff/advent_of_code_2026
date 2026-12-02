// Copyright © 2026 Brent Tunnicliff <brent@tunnicliff.dev>

import Testing

@testable import AdventOfCode

struct Day02Tests {
    @Test(
        arguments: [
            (input: "obbvb", expectedResult: 16),
            (input: "roygbv", expectedResult: 11),
            (input: "vbgyor", expectedResult: 30),
            (input: "vvvvvv", expectedResult: 35),
        ]
    )
    func testPart1(input: String, expectedResult: Int) {
        let challenge = Day02(data: input)
        #expect(challenge.part1() == expectedResult)
    }

    @Test(
        arguments: [
            (input: "rybryb", expectedResult: 32),
            (input: "vrvbvg", expectedResult: 33),
            (input: "groovyyoyo", expectedResult: 55),
            (input: "roygbvroygbvroygbv", expectedResult: 103),
        ]
    )
    func testPart2(input: String, expectedResult: Int) {
        let challenge = Day02(data: input)
        #expect(challenge.part2() == expectedResult)
    }
}
