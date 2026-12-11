// Copyright © 2026 Brent Tunnicliff <brent@tunnicliff.dev>

import AOCHelper
import Foundation
import RegexBuilder

struct Day11: AdventDay {
    let data: String

    private var instructions: [Instruction] {
        let lhsReference = Reference(Substring.self)
        let modifierReference = Reference(Substring.self)
        let rhsReference = Reference(Substring.self)

        let conditionReference = Reference(Substring?.self)
        let conditionValueReference = Reference(Substring?.self)

        let accRegex = One("acc")

        let numberRegex = Regex {
            Optionally("-")
            OneOrMore(.digit)
        }

        let referenceRegex = ChoiceOf {
            accRegex
            numberRegex
        }

        let modifierRegex = ChoiceOf {
            "+"
            "-"
        }

        let conditionRegex = ChoiceOf {
            ">"
            "<"
        }

        let instructionRegex = Regex {
            Anchor.startOfSubject

            accRegex
            One(.whitespace)
            "="
            One(.whitespace)
            Capture(referenceRegex, as: lhsReference)
            One(.whitespace)
            Capture(modifierRegex, as: modifierReference)
            One(.whitespace)
            Capture(referenceRegex, as: rhsReference)

            Optionally {
                One(.whitespace)
                "if"
                One(.whitespace)
                accRegex
                One(.whitespace)
                Capture(conditionRegex, as: conditionReference) { $0 }
                One(.whitespace)
                Capture(numberRegex, as: conditionValueReference) { $0 }
            }

            Anchor.endOfLine
        }

        var instructions: [Instruction] = []
        for row in data.split(separator: "\n") {
            guard let match = row.firstMatch(of: instructionRegex) else {
                preconditionFailure("Unable to match '\(row)'")
            }

            let lhs = Day11.Instruction.Reference(rawValue: match[lhsReference].toString())
            let modifier = Day11.Instruction.Modifier(rawValue: match[modifierReference].toString())
            let rhs = Day11.Instruction.Reference(rawValue: match[rhsReference].toString())

            let condition: Day11.Instruction.Condition?
            if let matchedCondition = match[conditionReference] {
                guard let value = match[conditionValueReference] else {
                    preconditionFailure("Unable to resolve conditionValueReference")
                }

                condition = Day11.Instruction.Condition(
                    rawValue: matchedCondition.toString(),
                    value: value.toString()
                )
            } else {
                condition = nil
            }

            instructions.append(
                Instruction(
                    condition: condition,
                    lhs: lhs,
                    modifier: modifier,
                    rhs: rhs
                )
            )
        }

        return instructions
    }

    func part1() -> Int {
        findLocation(of: 2026)
    }

    private func findLocation(of id: Int) -> Int {
        var acc = id
        for instruction in instructions {
            acc = instruction.calculate(acc: acc)
        }

        return acc
    }
}

extension Day11 {
    struct Instruction {
        let condition: Condition?
        let lhs: Reference
        let modifier: Modifier
        let rhs: Reference
    }
}

extension Day11.Instruction {
    enum Condition {
        case lessThan(Int)
        case greaterThan(Int)

        init(rawValue: String, value: String) {
            switch rawValue {
            case "<": self = .lessThan(value.toInt())
            case ">": self = .greaterThan(value.toInt())
            default: preconditionFailure("Unknown Condition '\(rawValue)'")
            }
        }
    }

    enum Modifier {
        case minus
        case plus

        init(rawValue: String) {
            switch rawValue {
            case "-": self = .minus
            case "+": self = .plus
            default: preconditionFailure("Unknown Calculation '\(rawValue)'")
            }
        }
    }

    enum Reference {
        case acc
        case value(Int)

        init(rawValue: String) {
            if rawValue == "acc" {
                self = .acc
            } else {
                self = .value(rawValue.toInt())
            }
        }
    }
}

extension Day11.Instruction {
    func calculate(acc: Int) -> Int {
        guard condition?.isValid(for: acc) ?? true else {
            return acc
        }

        let lhsValue = lhs.resolveValue(using: acc)
        let rhsValue = rhs.resolveValue(using: acc)
        return modifier.apply(lhs: lhsValue, rhs: rhsValue)
    }
}

extension Day11.Instruction.Modifier {
    func apply(lhs: Int, rhs: Int) -> Int {
        switch self {
        case .minus: lhs - rhs
        case .plus: lhs + rhs
        }
    }
}

extension Day11.Instruction.Condition {
    func isValid(for acc: Int) -> Bool {
        switch self {
        case let .lessThan(value): acc < value
        case let .greaterThan(value): acc > value
        }
    }
}

extension Day11.Instruction.Reference {
    func resolveValue(using acc: Int) -> Int {
        switch self {
        case .acc: acc
        case let .value(value): value
        }
    }
}
