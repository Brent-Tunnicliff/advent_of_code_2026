// Copyright © 2026 Brent Tunnicliff <brent@tunnicliff.dev>

import AOCHelper
import Algorithms
import SwiftPriorityQueue

struct Day07: AdventDay {
    let data: String

    var instructions: [Location: Instruction] {
        var results: [Location: Instruction] = [:]
        for row in data.split(separator: "\n") {
            if let match = row.firstMatch(of: /^(\w+) is at (\d+),(\d+)$/) {
                let name = match.output.1.toString()
                let coordinates = Coordinates(
                    x: match.output.2.toInt(),
                    y: match.output.3.toInt()
                )
                results[Location(rawValue: name)] = .at(coordinates)
            } else if let match = row.firstMatch(of: /^(\w+) is ([-+]\d+),([-+]\d+) from (\w+)$/) {
                let name = match.output.1.toString()
                let xCoordinatesModifier = match.output.2.toInt()
                let yCoordinatesModifier = match.output.3.toInt()
                let otherName = match.output.4.toString()

                results[Location(rawValue: name)] = .relative(
                    to: Location(rawValue: otherName),
                    x: xCoordinatesModifier,
                    y: yCoordinatesModifier
                )
            } else if let match = row.firstMatch(of: /^(\w+) is between (\w+) and (\w+)$/) {
                let name = match.output.1.toString()
                let otherNameOne = match.output.2.toString()
                let otherNameTwo = match.output.3.toString()

                results[Location(rawValue: name)] = .between(
                    Location(rawValue: otherNameOne),
                    Location(rawValue: otherNameTwo)
                )
            } else {
                preconditionFailure("Unable to map '\(row)'")
            }
        }

        return results
    }

    func part1() -> Int {
        let instructions = instructions

        let shovelCoordinates = getCoordinates(
            location: .shovel,
            allInstructions: instructions,
            cache: Cache()
        )

        // The template assumes we always return Int, so printing the real answer here.
        print("SHOVEL=\(shovelCoordinates.x),\(shovelCoordinates.y)")
        return shovelCoordinates.x + shovelCoordinates.y
    }

    // func part2() -> Int {}

    private func getCoordinates(
        location: Location,
        allInstructions: [Location: Instruction],
        cache: Cache
    ) -> Coordinates {
        if let cachedValue = cache[location] {
            return cachedValue
        }

        switch allInstructions[location] {
        case let .at(coordinates):
            cache[location] = coordinates
            return coordinates
        case let .relative(to, x, y):
            let otherCoordinates = getCoordinates(location: to, allInstructions: allInstructions, cache: cache)
            let coordinates = Coordinates(
                x: otherCoordinates.x + x,
                y: otherCoordinates.y + y
            )
            cache[location] = coordinates
            return coordinates
        case let .between(otherOne, otherTwo):
            let otherOneCoordinates = getCoordinates(location: otherOne, allInstructions: allInstructions, cache: cache)
            let otherTwoCoordinates = getCoordinates(location: otherTwo, allInstructions: allInstructions, cache: cache)

            let maxX = max(otherOneCoordinates.x, otherTwoCoordinates.x)
            let maxY = max(otherOneCoordinates.y, otherTwoCoordinates.y)
            let minX = min(otherOneCoordinates.x, otherTwoCoordinates.x)
            let minY = min(otherOneCoordinates.y, otherTwoCoordinates.y)

            let xDifference = maxX - minX
            let yDifference = maxY - minY

            let coordinates = Coordinates(
                x: maxX - (xDifference / 2),
                y: maxY - (yDifference / 2)
            )
            cache[location] = coordinates
            return coordinates
        case nil:
            preconditionFailure("Unable to find instructions for \(location)")
        }
    }
}

extension Day07 {
    enum Location: Hashable, CustomStringConvertible {
        case shovel
        case other(String)

        var description: String {
            switch self {
            case .shovel: "SHOVEL"
            case let .other(name): name
            }
        }

        init(rawValue: String) {
            if rawValue == Location.shovel.description {
                self = .shovel
            } else {
                self = .other(rawValue)
            }
        }
    }

    enum Instruction: Hashable {
        case at(Coordinates)
        case relative(to: Location, x: Int, y: Int)
        case between(Location, Location)
    }

    final class Cache {
        private var values: [Location: Coordinates] = [:]

        subscript(_ location: Location) -> Coordinates? {
            get {
                values[location]
            }
            set {
                values[location] = newValue
            }
        }
    }
}
