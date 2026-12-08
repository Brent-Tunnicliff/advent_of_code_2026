// Copyright © 2026 Brent Tunnicliff <brent@tunnicliff.dev>

import AOCHelper
import Algorithms
import SwiftPriorityQueue

struct Day06: AdventDay {
    let data: String

    var instructions: [Int: Set<Int>] {
        var results: [Int: Set<Int>] = [:]
        for row in data.split(separator: "\n") {
            let sections = row.split(separator: "-")
            precondition(sections.count == 2)
            let node = sections[0].toInt()
            let connections = sections[1].split(separator: ",").map { $0.toInt() }
            results[node] = connections.toSet()
        }

        return results
    }

    var lights: Set<Light> {
        var results: [Int: Light] = [:]
        let getLight: (Int) -> Light = {
            let light: Light

            if let cachedLight = results[$0] {
                light = cachedLight
            } else {
                light = Light(id: $0)
                results[$0] = light
            }

            return light
        }

        for instruction in instructions {
            let light = getLight(instruction.key)
            for connection in instruction.value {
                let otherLight = getLight(connection)
                light.connect(to: otherLight)
            }
        }

        return Set(results.values)
    }

    func part1() -> Int {
        findCommonCentre().id
    }

    // func part2() -> Int {}
}

extension Day06 {
    final class Light: Identifiable {
        let id: Int
        private(set) var connections: Set<Light> = []

        init(id: Int) {
            self.id = id
        }

        func connect(to other: Light) {
            other.connections.insert(self)
            connections.insert(other)
        }
    }
}

extension Day06.Light: CustomStringConvertible {
    var description: String {
        id.description
    }
}

extension Day06.Light: Comparable {
    static func < (lhs: borrowing Day06.Light, rhs: borrowing Day06.Light) -> Bool {
        lhs.id < rhs.id
    }
}

extension Day06.Light: Equatable {
    static func == (lhs: borrowing Day06.Light, rhs: borrowing Day06.Light) -> Bool {
        lhs.id == rhs.id && lhs.connectedLightIds == rhs.connectedLightIds
    }

    /// Returns the ids of connections.
    ///
    /// Useful for comparing to avoid infinite loops as the connection will also contain self as a connection.
    private var connectedLightIds: Set<ID> {
        connections.map(\.id).toSet()
    }
}

extension Day06.Light: Hashable {
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

// MARK: - Playground

extension Day06 {
    private func findCommonCentre() -> Light {
        // I printed a filtered list of only lights with 2 connections and got 4.
        // So going forward with the assumption that the shape is a square and those are the corners.
        let lights = lights
        let corners = lights.filter { $0.connections.count == 2 }
        precondition(corners.count == 4)

        var shortestDistances: [[Light: Int]] = []
        for corner in corners {
            let distances = getShortestDistances(from: corner)
            shortestDistances.append(distances)
        }

        guard let highestValue = shortestDistances.first?.max(by: { $0.value < $1.value })?.value else {
            preconditionFailure("Unable to get highest value")
        }

        let expectedCentreDistance = highestValue / 2
        var centreCounts: [Light: Int] = [:]
        for distances in shortestDistances {
            for (light, distance) in distances where distance == expectedCentreDistance {
                centreCounts[light] = (centreCounts[light] ?? 0) + 1
            }
        }

        guard let centre = centreCounts.max(by: { $0.value < $1.value })?.key else {
            preconditionFailure("Unable to get centre")
        }

        return centre
    }

    private func getShortestDistances(from corner: Light) -> [Light: Int] {
        var queue: [Light] = [corner]
        var results: [Light: Int] = [corner: 0]

        while !queue.isEmpty {
            let light = queue.removeFirst()
            guard let distance = results[light] else {
                preconditionFailure("No distance for \(light.id)")
            }

            let newDistanceValue = distance + 1

            for connection in light.connections where newDistanceValue < (results[connection] ?? .max) {
                results[connection] = newDistanceValue
                queue.append(connection)
            }
        }

        return results
    }
}
