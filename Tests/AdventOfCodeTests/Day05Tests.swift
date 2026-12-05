// Copyright © 2026 Brent Tunnicliff <brent@tunnicliff.dev>

import Testing

@testable import AdventOfCode

struct Day05Tests {
    // Smoke test data provided in the challenge question
    let testData = """
        [9] [*9] [/2] [1->9] [oct] [bksp]
        """

    @Test
    func buttons() {
        let challenge = Day05(data: testData)
        #expect(
            challenge.buttons == [
                .append(9),
                .multiply(9),
                .divide(2),
                .replace(from: 1, to: 9),
                .octal,
                .backspace,
            ]
        )
    }

    @Test
    func testPart1() {
        let challenge = Day05(data: testData)
        #expect(challenge.part1() == 4268)
    }

//    @Test
//    func testPart2() {
//        let challenge = Day05(data: part2TestData)
//        #expect(challenge.part2() == 16)
//    }
}
