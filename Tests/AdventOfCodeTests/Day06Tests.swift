// Copyright © 2026 Brent Tunnicliff <brent@tunnicliff.dev>

import Testing

@testable import AdventOfCode

struct Day06Tests {
    private typealias Light = Day06.Light

    // Smoke test data provided in the challenge question
    let testData = """
        7-8
        6-9,8
        1-4,6
        5-7,6,2
        9-2,4
        3-1
        8-3
        """

    @Test
    func instructions() {
        let challenge = Day06(data: testData)
        let expectedResult: [Int: Set<Int>] = [
            7: [8],
            6: [9, 8],
            1: [4, 6],
            5: [7, 6, 2],
            9: [2, 4],
            3: [1],
            8: [3],
        ]

        #expect(challenge.instructions == expectedResult)
    }

    @Test
    func lights() {
        let challenge = Day06(data: testData)
        let lightOne = Light(id: 1)
        let lightTwo = Light(id: 2)
        let lightThree = Light(id: 3)
        let lightFour = Light(id: 4)
        let lightFive = Light(id: 5)
        let lightSix = Light(id: 6)
        let lightSeven = Light(id: 7)
        let lightEight = Light(id: 8)
        let lightNine = Light(id: 9)

        // Expected mappings, being explicit as to what is expected where,
        // even if we don't actually need to do the mapping both ways.

        lightOne.connect(to: lightThree)
        lightOne.connect(to: lightFour)
        lightOne.connect(to: lightSix)

        lightTwo.connect(to: lightFive)
        lightTwo.connect(to: lightNine)

        lightThree.connect(to: lightOne)
        lightThree.connect(to: lightEight)

        lightFour.connect(to: lightOne)
        lightFour.connect(to: lightNine)

        lightFive.connect(to: lightTwo)
        lightFive.connect(to: lightSix)
        lightFive.connect(to: lightSeven)

        lightSix.connect(to: lightOne)
        lightSix.connect(to: lightFive)
        lightSix.connect(to: lightEight)
        lightSix.connect(to: lightNine)

        lightSeven.connect(to: lightFive)
        lightSeven.connect(to: lightEight)

        lightEight.connect(to: lightThree)
        lightEight.connect(to: lightSix)
        lightEight.connect(to: lightSeven)

        lightNine.connect(to: lightTwo)
        lightNine.connect(to: lightFour)
        lightNine.connect(to: lightSix)

        let expectedResult: Set<Light> = [
            lightOne,
            lightTwo,
            lightThree,
            lightFour,
            lightFive,
            lightSix,
            lightSeven,
            lightEight,
            lightNine,
        ]

        #expect(challenge.lights == expectedResult)
    }

    @Test
    func testPart1() {
        let challenge = Day06(data: testData)
        #expect(challenge.part1() == 6)
    }
}
