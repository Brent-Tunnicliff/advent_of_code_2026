// Copyright © 2026 Brent Tunnicliff <brent@tunnicliff.dev>

import AOCHelper
import Algorithms

struct Day05: AdventDay {
    let data: String

    var buttons: [Button] {
        data.split(separator: " ")
            .map {
                Button.init(rawValue: $0.description)
            }
    }

    func part1() -> Int {
        findReachableNumbers(buttonLimit: 3)
    }

    func part2() -> Int {
        findReachableNumbers(buttonLimit: .max)
    }

    private func findReachableNumbers(buttonLimit: Int) -> Int {
        var cache: [CacheKey: Value]? = buttonLimit == .max ? [:] : nil

        var queue: [(value: Value, button: Button, history: [Button])] = []
        for button in buttons {
            queue.append((value: Value(), button: button, history: []))
        }

        var numbersReached: [UInt: [Button]] = [:]

        while !queue.isEmpty {
            let (initialValue, button, initialHistory) = queue.removeLast()
            let cacheKey = CacheKey(initialValue: initialValue, button: button)
            let newHistory = initialHistory + [button]

            guard
                // We are at the limit.
                newHistory.count <= buttonLimit,
                // If we have processed this before than no need to continue with it.
                cache?[cacheKey] == nil
            else {
                continue
            }

            var newValue = initialValue
            newValue.apply(button: button)

            guard newValue.isValid else {
                continue
            }

            // If we have processed this before than no need to continue with it.
            if buttonLimit == .max, numbersReached[newValue.currentValue] != nil {
                continue
            }

            cache?[cacheKey] = newValue
            numbersReached[newValue.currentValue] = newHistory

            let buttonsToTriggerNext = buttons.filter {
                switch $0 {
                case .append, .replace: true
                // If the current value is 0 then then these buttons are pointless.
                case .backspace, .divide, .multiply, .octal: newValue.currentValue != 0
                }
            }

            for button in buttonsToTriggerNext {
                queue.append((value: newValue, button: button, history: newHistory))
            }
        }

        var results = 0
        for number in numbersReached.keys {
            results += Int(number)
        }

        return results
    }
}

extension Day05 {
    enum Button: Hashable {
        case append(UInt8)
        case backspace
        case divide(UInt8)
        case multiply(UInt8)
        case octal
        case replace(from: UInt8, to: UInt8)
    }

    struct Value: Hashable {
        private var digits: [UInt8]

        init() {
            self.digits = [0]
        }

        var currentValue: UInt {
            digits.map(\.description).joined().asUInt
        }

        var isValid: Bool {
            digits.count <= 4
        }

        mutating func apply(button: Button) {
            switch button {
            case let .append(value): applyAppend(value)
            case .backspace: applyBackspace()
            case let .divide(value): applyDivide(value)
            case let .multiply(value): applyMultiply(value)
            case let .replace(from, to): applyReplace(from: from, to: to)
            case .octal: applyOctal()
            }
        }

        private mutating func applyAppend(_ value: UInt8) {
            guard digits != [0] else {
                digits = [value]
                return
            }

            digits.append(value)
        }

        private mutating func applyBackspace() {
            guard digits.count > 1 else {
                digits = [0]
                return
            }

            _ = digits.popLast()
        }

        private mutating func applyDivide(_ value: UInt8) {
            // If it is currently zero then that is what we will end with anyway, so just skip.
            guard digits != [0] else {
                return
            }

            saveDigits(newValue: currentValue / UInt(value))
        }

        private mutating func applyMultiply(_ value: UInt8) {
            // If it is currently zero then that is what we will end with anyway, so just skip.
            guard digits != [0] else {
                return
            }

            saveDigits(newValue: currentValue * UInt(value))
        }

        private mutating func applyReplace(from: UInt8, to: UInt8) {
            guard digits.contains(from) else {
                return
            }

            digits = digits.map {
                if $0 == from {
                    to
                } else {
                    $0
                }
            }
        }

        /// Converts a decimal to an octal.
        private mutating func applyOctal() {
            // If it is currently zero then that is what we will end with anyway, so just skip.
            guard digits != [0] else {
                return
            }

            var newDigits: [UInt8] = []

            var currentValue = currentValue
            while currentValue > 0 {
                let (newValue, remainder) = currentValue.quotientAndRemainder(dividingBy: 8)
                newDigits = [UInt8(remainder)] + newDigits
                currentValue = newValue
            }

            digits = newDigits
        }

        private mutating func saveDigits(newValue: UInt) {
            digits = []
            for character in newValue.description {
                digits.append(character.description.asUInt8)
            }
        }
    }

    fileprivate struct CacheKey: Hashable {
        let initialValue: Value
        let button: Button
    }
}

extension Day05.Button {
    init(rawValue: String) {
        self =
            if rawValue.firstMatch(of: /\[bksp]/) != nil {
                .backspace
            } else if rawValue.firstMatch(of: /\[oct\]/) != nil {
                .octal
            } else if let match = rawValue.firstMatch(of: /\[(\d+)]/) {
                .append(match.output.1.asUInt8)
            } else if let match = rawValue.firstMatch(of: /\[\*(\d+)]/) {
                .multiply(match.output.1.asUInt8)
            } else if let match = rawValue.firstMatch(of: /\[\/(\d+)]/) {
                .divide(match.output.1.asUInt8)
            } else if let match = rawValue.firstMatch(of: /\[(\d+)\->(\d+)]/) {
                .replace(
                    from: match.output.1.asUInt8,
                    to: match.output.2.asUInt8
                )
            } else {
                fatalError("Unable to convert '\(rawValue)' to Button")
            }
    }
}

extension StringProtocol {
    fileprivate var asUInt8: UInt8 {
        guard let value = UInt8(self) else {
            fatalError("Unable to convert '\(self)' to UInt8")
        }

        return value
    }

    fileprivate var asUInt: UInt {
        guard let value = UInt(self) else {
            fatalError("Unable to convert '\(self)' to UInt")
        }

        return value
    }
}
