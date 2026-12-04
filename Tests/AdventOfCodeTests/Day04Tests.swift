// Copyright © 2026 Brent Tunnicliff <brent@tunnicliff.dev>

import Testing

@testable import AdventOfCode

struct Day04Tests {
    // Smoke test data provided in the challenge question
    let part1TestData = """
        rgbrgbrgbr
        ?rv
        o??v???y
        ??bg?v??
        ??b?????
        ???
        """

    @Test
    func testPart1() {
        let challenge = Day04(data: part1TestData)
        #expect(challenge.part1() == 16)
    }

    // Smoke test data provided in the challenge question
    let part2TestData = """
        rro??
        ?g
        ?g???
        ??r?????
        ??g?
        ??
        yy?v?o
        ???v
        b?g??
        ?y??v?or
        ????r?o
        ??
        ?????
        ?r??v?r
        """

    @Test
    func testPart2() {
        let challenge = Day04(data: part2TestData)
        #expect(challenge.part2() == 16)
    }
}
