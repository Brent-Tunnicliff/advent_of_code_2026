// Copyright © 2026 Brent Tunnicliff <brent@tunnicliff.dev>

import AOCHelper
import Algorithms

struct Day04: AdventDay {
    let data: String

    private var barcodes: [Barcode] {
        data.split(separator: "\n")
            .map { row in
                row.map { character in
                    guard let digit = BarcodeDigit(rawValue: character) else {
                        fatalError("Unknown character '\(character)'")
                    }

                    return digit
                }
            }
    }

    func part1() -> Int {
        var result = 0

        for barcode in barcodes {
            result += calculateMinimumNumberOfInstructions(for: barcode)
        }

        return result
    }

    func part2() -> Int {
        var combinedBarcode: Barcode = []
        for barcode in barcodes {
            combinedBarcode.append(contentsOf: barcode)
        }

        return calculateMinimumNumberOfInstructions(for: combinedBarcode)
    }

    private func calculateMinimumNumberOfInstructions(for barcode: Barcode) -> Int {
        let uniqueKnownDigits = Set(barcode.filter(\.isKnown))
        guard uniqueKnownDigits.count > 1 else {
            return 1
        }

        var numberOfDigits = uniqueKnownDigits.count
        var calculatingNumberOfDigits = true
        while calculatingNumberOfDigits {
            guard numberOfDigits < barcode.count else {
                calculatingNumberOfDigits = false
                break
            }

            let chunks = barcode.chunks(ofCount: numberOfDigits)
                .map { Array($0) }

            let firstDigits = chunks[chunks.startIndex]

            var isValid = true
            var firstDigitsWithAssumedValues = firstDigits
            for chunk in chunks.dropFirst() {
                guard isValid else {
                    break
                }

                for (index, digit) in Array(chunk).enumerated() where digit != .unknown {
                    if firstDigitsWithAssumedValues[index] == .unknown {
                        firstDigitsWithAssumedValues[index] = digit
                    } else if firstDigitsWithAssumedValues[index] != digit {
                        isValid = false
                        break
                    }
                }
            }

            if isValid {
                calculatingNumberOfDigits = false
            } else {
                numberOfDigits += 1
            }
        }

        return numberOfDigits
    }
}

extension Day04 {
    fileprivate typealias Barcode = [BarcodeDigit]
    fileprivate enum BarcodeDigit: Character, CaseIterable {
        case red = "r"
        case orange = "o"
        case yellow = "y"
        case green = "g"
        case blue = "b"
        case violet = "v"
        case unknown = "?"

        var isKnown: Bool {
            self != .unknown
        }
    }
}
