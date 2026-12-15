import Foundation

nonisolated enum TipPreset: Int, CaseIterable, Equatable {
    case none = 0
    case ten = 10
    case fifteen = 15
    case twenty = 20

    static let `default` = TipPreset.fifteen

    var rate: Decimal { Decimal(rawValue) / 100 }
}

nonisolated struct SplitCalculator: Equatable {
    var bill: Decimal
    var people: Int
    var preset: TipPreset = .default

    var tip: Decimal { bill > 0 ? bill * preset.rate : 0 }

    var total: Decimal { bill > 0 ? bill + tip : 0 }

    var perPerson: Decimal {
        guard people > 0 else { return 0 }
        return total / Decimal(people)
    }
}
