// Copyright © 2026 Brent Tunnicliff <brent@tunnicliff.dev>

import AOCHelper
import Testing

@testable import AdventOfCode

struct Day07Tests {
    typealias Location = Day07.Location
    typealias Instruction = Day07.Instruction

    // Smoke test data provided in the challenge question
    let testData = """
        A is at 10606,13707
        B is +17,-161 from A
        C is -91,+60 from D
        E is at 10379,13888
        G is +0,-0 from H
        SHOVEL is between F and C
        F is at 9960,13817
        D is between E and B
        """

    @Test
    func instructions() {
        let challenge = Day07(data: testData)
        let expectedResult: [Location: Instruction] = [
            .other("A"): .at(Coordinates(x: 10606, y: 13707)),
            .other("B"): .relative(to: .other("A"), x: 17, y: -161),
            .other("C"): .relative(to: .other("D"), x: -91, y: 60),
            .other("E"): .at(Coordinates(x: 10379, y: 13888)),
            .other("G"): .relative(to: .other("H"), x: 0, y: 0),
            .shovel: .between(.other("F"), .other("C")),
            .other("F"): .at(Coordinates(x: 9960, y: 13817)),
            .other("D"): .between(.other("E"), .other("B")),
        ]

        #expect(challenge.instructions == expectedResult)
    }

    @Test
    func testPart1() {
        let challenge = Day07(data: testData)
        #expect(challenge.part1() == "10185,13797")
    }
}
