// Copyright © 2026 Brent Tunnicliff <brent@tunnicliff.dev>

import Testing

@testable import AdventOfCode

struct Day03Tests {
    @Test(
        arguments: [
            (
                input: """
                #...#
                .....
                .....
                .....
                #...#
                """,
                expectedResult: 1
            ),
            (
                input: """
                .#..#
                .....
                .....
                .#..#
                .....
                """,
                expectedResult: 1
            ),
            (
                input: """
                .....
                .....
                .##..
                .##..
                .....
                """,
                expectedResult: 1
            ),
            (
                input: """
                #.###
                .##.#
                ##.##
                .#.#.
                .##.#
                """,
                expectedResult: 1
            ),
            (
                input: """
                #..#
                .##.
                .##.
                #..#
                """,
                expectedResult: 2
            ),
            (
                input: """
                #...#
                .....
                ..#.#
                .....
                #.#.#
                """,
                expectedResult: 2
            ),
            (
                input: """
                #...#..
                .......
                ..#...#
                .......
                #...#..
                .......
                ..#...#
                """,
                expectedResult: 2
            ),
            (
                input: """
                .##..
                .##.#
                .....
                #.##.
                ..##.
                """,
                expectedResult: 2
            ),
            (
                input: """
                #.#.#
                .....
                #.#.#
                .....
                #.#.#
                """,
                expectedResult: 5
            ),
            (
                input: """
                #####
                #####
                #####
                #####
                #####
                """,
                expectedResult: 30
            ),
        ]
    )
    func testPart1(input: String, expectedResult: Int) {
        let challenge = Day03(data: input)
        #expect(challenge.part1() == expectedResult)
    }

    @Test(
        arguments: [
            (
                input: """
                #...#
                .....
                .....
                .....
                #...#
                """,
                expectedResult: 1
            ),
            (
                input: """
                .#...
                ....#
                .....
                #....
                ...#.
                """,
                expectedResult: 1
            ),
            (
                input: """
                ..#..
                .....
                #...#
                .....
                ..#..
                """,
                expectedResult: 1
            ),
            (
                input: """
                ....#..
                .......
                #......
                .......
                ......#
                .......
                ..#....
                """,
                expectedResult: 1
            ),
            (
                input: """
                #..#..#
                .......
                .......
                #..#..#
                .......
                .......
                #..#..#
                """,
                expectedResult: 6
            ),
            (
                input: """
                ..#....
                ....#..
                .#....#
                ...#...
                #....#.
                ..#....
                ....#..
                """,
                expectedResult: 6
            ),
            (
                input: """
                #.###
                .##.#
                ##.##
                .#.#.
                .##.#
                """,
                expectedResult: 5
            ),
            (
                input: """
                #######
                #######
                #######
                #######
                #######
                #######
                #######
                """,
                expectedResult: 196
            ),
        ]
    )
    func testPart2(input: String, expectedResult: Int) {
        let challenge = Day03(data: input)
        #expect(challenge.part2() == expectedResult)
    }
}
