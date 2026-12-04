// Copyright © 2026 Brent Tunnicliff <brent@tunnicliff.dev>

import Testing

@testable import AdventOfCode

struct Day04Tests {
    // Smoke test data provided in the challenge question
    let testData = """
        rgbrgbrgbr
        ?rv
        o??v???y
        ??bg?v??
        ??b?????
        ???
        """

    @Test
    func testPart1() {
        let challenge = Day04(data: testData)
        #expect(challenge.part1() == 16)
    }

//    @Test
//    func testPart2() {
//        let challenge = Day04(data: testData)
//        #expect(challenge.part2() == )
//    }
}
