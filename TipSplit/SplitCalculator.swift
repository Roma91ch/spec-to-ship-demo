import Foundation

nonisolated struct SplitCalculator: Equatable {
    var bill: Decimal
    var people: Int

    var perPerson: Decimal {
        guard people > 0 else { return 0 }
        return bill / Decimal(people)
    }
}
