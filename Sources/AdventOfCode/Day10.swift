// Copyright © 2026 Brent Tunnicliff <brent@tunnicliff.dev>

import AOCHelper
import Algorithms
import Foundation
import SwiftPriorityQueue

struct Day10: AdventDay {
    let data: String

    private var grids: [Grid] {
        var grids: [Grid] = []

        for gridInput in data.split(separator: "\n\n") {
            grids.append(
                Grid(data: gridInput.toString(), valueMapper: Item.init(rawValue:))
            )
        }

        return grids
    }

    func part1() -> Int {
        var results = 0

        for grid in grids {
            var count = 0
            for (_, path) in findQuickestPaths(for: grid.removing(value: .crystal)) {
                count += path.count
            }

            if results == 0 {
                results = count
            } else {
                results *= count
            }
        }

        return results
    }

    private func findQuickestPaths(for grid: Grid) -> [UUID: [Coordinates]] {
        var robots: [(UUID, Coordinates)] = []
        for item in grid.values {
            guard let id = item.value.robotId else {
                continue
            }

            robots.append((id, item.key))
        }

        var results: [UUID: [Coordinates]] = [:]
        for (robot, coordinates) in robots {
            grid[coordinates] = .path
            results[robot] = findQuickestPathForRobot(from: coordinates, in: grid)
        }

        return results
    }

    private func findQuickestPathForRobot(from: Coordinates, in grid: Grid) -> [Coordinates] {
        var result: [Coordinates] = []

        var queue: [(position: Coordinates, history: [Coordinates])] = [(from, [])]

        while !queue.isEmpty {
            let (position, history) = queue.removeFirst()
            if !result.isEmpty, result.count <= history.count {
                continue
            }

            guard grid[position] != .shelter else {
                result = history
                continue
            }

            for direction in CompassDirection.allCases {
                let nextPosition = position.next(in: direction)
                guard grid[nextPosition] != nil, !history.contains(nextPosition) else {
                    continue
                }

                let newHistory = history + [position]
                queue.append((nextPosition, newHistory))
            }
        }

        return result
    }
}

extension Day10 {
    typealias Grid = MutableGrid<Coordinates, Item>

    enum Item: CustomStringConvertible, Hashable {
        case crystal
        case path
        case robot(UUID)
        case shelter

        init(rawValue: String) {
            switch rawValue {
            case Item.crystal.description: self = .crystal
            case Item.path.description: self = .path
            case Item.shelter.description: self = .shelter
            case Item.robot(UUID()).description: self = .robot(UUID())
            default: preconditionFailure("Unexpected value '\(rawValue)'")
            }
        }

        var description: String {
            switch self {
            case .path: "."
            case .crystal: "#"
            case .robot: "@"
            case .shelter: "S"
            }
        }

        var robotId: UUID? {
            switch self {
            case .crystal, .path, .shelter: nil
            case let .robot(id): id
            }
        }
    }
}
