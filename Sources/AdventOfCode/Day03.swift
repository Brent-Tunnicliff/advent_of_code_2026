// Copyright © 2026 Brent Tunnicliff <brent@tunnicliff.dev>

import AOCHelper
import Algorithms

struct Day03: AdventDay {
    let data: String

    private var grid: Grid {
        Grid(data: data)
    }

    func part1() -> Int {
        // We can ignore the ground positions.
        let grid = grid.removing(value: .ground)
        let startingPositions = grid.values.keys
        var result = 0

        for startingPosition in startingPositions {
            let topTrailingPositions = grid.values.keys.filter {
                $0.y == startingPosition.y && $0.x > startingPosition.x
            }

            for topTrailingPosition in topTrailingPositions {
                let difference = topTrailingPosition.x - startingPosition.x
                let bottomLeadingPosition = startingPosition.next(in: .south, distance: difference)
                let bottomTrailingPosition = topTrailingPosition.next(in: .south, distance: difference)
                if grid[bottomLeadingPosition] == .tree, grid[bottomTrailingPosition] == .tree {
                    result += 1
                }
            }
        }

        return result
    }

    func part2() -> Int {
        // We can ignore the ground positions.
        let grid = grid.removing(value: .ground)
        let startingPositions = grid.values.keys
        var result = 0

        for startingPosition in startingPositions {
            // We need to account for rotated/diagonal boxes too now.
            let topTrailingPositions = grid.values.keys.filter {
                ($0.y == startingPosition.y && $0.x > startingPosition.x)
                    || ($0.y > startingPosition.y && $0.x > startingPosition.x)
            }

            for topTrailingPosition in topTrailingPositions {
                let differenceX = topTrailingPosition.x - startingPosition.x
                let differenceY = topTrailingPosition.y - startingPosition.y
                let bottomLeadingPosition = Grid.Key(
                    x: startingPosition.x - differenceY,
                    y: startingPosition.y + differenceX
                )

                let bottomTrailingPosition = Grid.Key(
                    x: topTrailingPosition.x - differenceY,
                    y: topTrailingPosition.y + differenceX
                )

                if grid[bottomLeadingPosition] == .tree, grid[bottomTrailingPosition] == .tree {
                    result += 1
                }
            }
        }

        return result
    }
}

extension Day03 {
    private typealias Grid = ImmutableGrid<Coordinates, Value>

    private enum Value: String, GridValueType, CaseIterable {
        case tree = "#"
        case ground = "."

        var description: String { rawValue }
    }
}
