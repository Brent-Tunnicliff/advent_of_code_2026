// Copyright © 2026 Brent Tunnicliff <brent@tunnicliff.dev>

import AOCHelper
import Algorithms
import SwiftPriorityQueue

struct Day09: AdventDay {
    let data: String

    private var grid: Grid {
        Grid(data: data)
    }

    func part1() -> Int {
        let grid = grid
        populate(grid: grid)
        return calculateMicroseconds(of: grid)
    }

    private func populate(grid: Grid) {
        populateCornersIfMissing(in: grid)
        var previousGridState = grid.toImmutableGrid()

        while true {
            var queue: [Coordinates] = []

            for known in grid.values.filter({ $0.value != .damaged }).map(\.key) {
                queue.append(
                    contentsOf: getDamagedTiles(surrounding: known, in: grid)
                )
            }

            while !queue.isEmpty {
                let coordinates = queue.removeFirst()
                guard let newTile = resolveDamagedTileIfPossible(at: coordinates, in: grid) else {
                    continue
                }

                grid[coordinates] = newTile

                queue.append(
                    contentsOf: getDamagedTiles(surrounding: coordinates, in: grid)
                )
            }

            // We want to keep iterating until no more changes happen
            if grid == previousGridState {
                break
            } else {
                previousGridState = grid.toImmutableGrid()
            }
        }
    }

    private func populateCornersIfMissing(in grid: Grid) {
        guard let maxX = grid.values.keys.map(\.x).max(), let maxY = grid.values.keys.map(\.y).max() else {
            preconditionFailure("Empty grid")
        }

        let bottomLeadingCoordinates = Coordinates(x: 0, y: maxY)
        if grid[bottomLeadingCoordinates] == .damaged {
            grid[bottomLeadingCoordinates] = .aboveRightTrace
        }

        let bottomTrailingCoordinates = Coordinates(x: maxX, y: maxY)
        if grid[bottomTrailingCoordinates] == .damaged {
            grid[bottomTrailingCoordinates] = .aboveLeftTrace
        }

        let topLeadingCoordinates = Coordinates(x: 0, y: 0)
        if grid[topLeadingCoordinates] == .damaged {
            grid[topLeadingCoordinates] = .belowRightTrace
        }

        let topTrailingCoordinates = Coordinates(x: maxX, y: 0)
        if grid[topTrailingCoordinates] == .damaged {
            grid[topTrailingCoordinates] = .belowLeftTrace
        }
    }

    private func getDamagedTiles(surrounding coordinates: Coordinates, in grid: Grid) -> [Coordinates] {
        var damaged: [Coordinates] = []
        for direction in CompassDirection.allCases {
            let coordinates = coordinates.next(in: direction)
            if grid[coordinates] == .damaged {
                damaged.append(coordinates)
            }
        }

        return damaged
    }

    @discardableResult
    private func resolveDamagedTileIfPossible(at coordinates: Coordinates, in grid: Grid) -> Tile? {
        // Sanity check that the tile is actually damaged.
        if grid[coordinates] != .damaged {
            nil
        } else if grid.isAboveLeftTrace(at: coordinates) {
            .aboveLeftTrace
        } else if grid.isAboveRightTrace(at: coordinates) {
            .aboveRightTrace
        } else if grid.isBelowLeftTrace(at: coordinates) {
            .belowLeftTrace
        } else if grid.isBelowRightTrace(at: coordinates) {
            .belowRightTrace
        } else if grid.isHorizontalTrace(at: coordinates) {
            .horizontalTrace
        } else if grid.isVerticalTrace(at: coordinates) {
            .verticalTrace
        } else {
            nil
        }
    }

    private func calculateMicroseconds(of grid: Grid) -> Int {
        var result = 0

        for (coordinates, tile) in grid.values {
            let baseValue = tile.microsecondsToPrint
            guard baseValue > 0 else {
                continue
            }

            let positionFactor = 1 + coordinates.y + (coordinates.x * 1000)

            result += baseValue * positionFactor
        }

        return result
    }
}

extension Day09 {
    typealias Grid = MutableGrid<Coordinates, Tile>

    enum Tile: String, CaseIterable, CustomStringConvertible {
        case aboveLeftTrace = "J"
        case aboveRightTrace = "L"
        case belowLeftTrace = "7"
        case belowRightTrace = "F"
        case damaged = "."
        case horizontalTrace = "-"
        case obstruction = "#"
        case verticalTrace = "|"

        var description: String { rawValue }

        var microsecondsToPrint: Int {
            switch self {
            case .aboveLeftTrace: 13
            case .aboveRightTrace: 11
            case .belowLeftTrace: 7
            case .belowRightTrace: 5
            case .horizontalTrace: 3
            case .verticalTrace: 2
            case .damaged, .obstruction: 0
            }
        }
    }
}

extension [Day09.Tile] {
    func contains(_ value: Element?) -> Bool {
        guard let value else {
            return false
        }

        return contains(value)
    }
}

extension Day09.Grid {
    // MARK: Trace

    func isAboveLeftTrace(at coordinates: Coordinates) -> Bool {
        isTrace(
            isOneConnected: isTileConnected(above: coordinates),
            isOneDamaged: isDamaged(above: coordinates),
            isTwoConnected: isTileConnected(leading: coordinates),
            isTwoDamaged: isDamaged(leading: coordinates),
            isThreeBlocked: connectBlockedTo(below: coordinates),
            isFourBlocked: connectBlockedTo(trailing: coordinates)
        )
    }

    func isAboveRightTrace(at coordinates: Coordinates) -> Bool {
        isTrace(
            isOneConnected: isTileConnected(above: coordinates),
            isOneDamaged: isDamaged(above: coordinates),
            isTwoConnected: isTileConnected(trailing: coordinates),
            isTwoDamaged: isDamaged(trailing: coordinates),
            isThreeBlocked: connectBlockedTo(below: coordinates),
            isFourBlocked: connectBlockedTo(leading: coordinates)
        )
    }

    func isBelowLeftTrace(at coordinates: Coordinates) -> Bool {
        isTrace(
            isOneConnected: isTileConnected(below: coordinates),
            isOneDamaged: isDamaged(below: coordinates),
            isTwoConnected: isTileConnected(leading: coordinates),
            isTwoDamaged: isDamaged(leading: coordinates),
            isThreeBlocked: connectBlockedTo(above: coordinates),
            isFourBlocked: connectBlockedTo(trailing: coordinates)
        )
    }

    func isBelowRightTrace(at coordinates: Coordinates) -> Bool {
        isTrace(
            isOneConnected: isTileConnected(below: coordinates),
            isOneDamaged: isDamaged(below: coordinates),
            isTwoConnected: isTileConnected(trailing: coordinates),
            isTwoDamaged: isDamaged(trailing: coordinates),
            isThreeBlocked: connectBlockedTo(above: coordinates),
            isFourBlocked: connectBlockedTo(leading: coordinates)
        )
    }

    func isHorizontalTrace(at coordinates: Coordinates) -> Bool {
        isTrace(
            isOneConnected: isTileConnected(leading: coordinates),
            isOneDamaged: isDamaged(leading: coordinates),
            isTwoConnected: isTileConnected(trailing: coordinates),
            isTwoDamaged: isDamaged(trailing: coordinates),
            isThreeBlocked: connectBlockedTo(above: coordinates),
            isFourBlocked: connectBlockedTo(below: coordinates)
        )
    }

    func isVerticalTrace(at coordinates: Coordinates) -> Bool {
        isTrace(
            isOneConnected: isTileConnected(above: coordinates),
            isOneDamaged: isDamaged(above: coordinates),
            isTwoConnected: isTileConnected(below: coordinates),
            isTwoDamaged: isDamaged(below: coordinates),
            isThreeBlocked: connectBlockedTo(leading: coordinates),
            isFourBlocked: connectBlockedTo(trailing: coordinates)
        )
    }

    private func isTrace(
        isOneConnected: Bool,
        isOneDamaged: @autoclosure () -> Bool,
        isTwoConnected: Bool,
        isTwoDamaged: @autoclosure () -> Bool,
        isThreeBlocked: Bool,
        isFourBlocked: Bool
    ) -> Bool {
        switch (isOneConnected, isTwoConnected, isThreeBlocked, isFourBlocked) {
        case (true, true, _, _):
            true
        case (false, true, true, true):
            isOneDamaged()
        case (true, false, true, true):
            isTwoDamaged()
        case (false, false, true, true):
            isOneDamaged() && isTwoDamaged()
        case (_, _, false, _), (_, _, _, false):
            false
        }
    }

    // MARK: Connected

    private var validTopTileTraces: [Value] { [.verticalTrace, .belowLeftTrace, .belowRightTrace] }
    func isTileConnected(above coordinates: Coordinates) -> Bool {
        isTileConnected(
            direction: .north,
            coordinates: coordinates,
            validTilesTraces: validTopTileTraces
        )
    }

    private var validBelowTilesTraces: [Value] { [.verticalTrace, .aboveLeftTrace, .aboveRightTrace] }
    func isTileConnected(below coordinates: Coordinates) -> Bool {
        isTileConnected(
            direction: .south,
            coordinates: coordinates,
            validTilesTraces: validBelowTilesTraces
        )
    }

    private var validLeadingTilesTraces: [Value] { [.horizontalTrace, .aboveRightTrace, .belowRightTrace] }
    func isTileConnected(leading coordinates: Coordinates) -> Bool {
        isTileConnected(
            direction: .west,
            coordinates: coordinates,
            validTilesTraces: validLeadingTilesTraces
        )
    }

    private var validTrailingTilesTraces: [Value] { [.horizontalTrace, .aboveLeftTrace, .belowLeftTrace] }
    func isTileConnected(trailing coordinates: Coordinates) -> Bool {
        isTileConnected(
            direction: .east,
            coordinates: coordinates,
            validTilesTraces: validTrailingTilesTraces
        )
    }

    private func isTileConnected(
        direction: CompassDirection,
        coordinates: Coordinates,
        validTilesTraces: [Value]
    ) -> Bool {
        validTilesTraces.contains(
            self[coordinates.next(in: direction)]
        )
    }

    // MARK: Cannot blocked

    func connectBlockedTo(above coordinates: Coordinates) -> Bool {
        connectBlockedTo(
            direction: .north,
            coordinates: coordinates,
            validTilesTraces: validTopTileTraces
        )
    }

    func connectBlockedTo(below coordinates: Coordinates) -> Bool {
        connectBlockedTo(
            direction: .south,
            coordinates: coordinates,
            validTilesTraces: validBelowTilesTraces
        )
    }

    func connectBlockedTo(leading coordinates: Coordinates) -> Bool {
        connectBlockedTo(
            direction: .west,
            coordinates: coordinates,
            validTilesTraces: validLeadingTilesTraces
        )
    }

    func connectBlockedTo(trailing coordinates: Coordinates) -> Bool {
        connectBlockedTo(
            direction: .east,
            coordinates: coordinates,
            validTilesTraces: validTrailingTilesTraces
        )
    }

    private func connectBlockedTo(
        direction: CompassDirection,
        coordinates: Coordinates,
        validTilesTraces: [Value]
    ) -> Bool {
        guard self[coordinates.next(in: direction)] != nil else {
            return true
        }

        let isTileConnected = isTileConnected(
            direction: direction,
            coordinates: coordinates,
            validTilesTraces: validTilesTraces
        )
        let isTileDamaged = isDamaged(direction: direction, coordinates: coordinates)
        return !isTileConnected && !isTileDamaged
    }

    // MARK: Damaged

    func isDamaged(above coordinates: Coordinates) -> Bool {
        isDamaged(direction: .north, coordinates: coordinates)
    }

    func isDamaged(below coordinates: Coordinates) -> Bool {
        isDamaged(direction: .south, coordinates: coordinates)
    }

    func isDamaged(leading coordinates: Coordinates) -> Bool {
        isDamaged(direction: .west, coordinates: coordinates)
    }

    func isDamaged(trailing coordinates: Coordinates) -> Bool {
        isDamaged(direction: .east, coordinates: coordinates)
    }

    private func isDamaged(direction: CompassDirection, coordinates: Coordinates) -> Bool {
        self[coordinates.next(in: direction)] == .damaged
    }
}
