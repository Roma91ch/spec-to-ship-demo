import Testing
@testable import TipSplit

struct SplitCalculatorTests {
    @Test func defaultPresetIsFifteenPercent() {
        #expect(SplitCalculator(bill: 100, people: 1).preset == .fifteen)
    }

    @Test func tipFollowsPreset() {
        #expect(SplitCalculator(bill: 80, people: 1, preset: .none).tip == 0)
        #expect(SplitCalculator(bill: 80, people: 1, preset: .ten).tip == 8)
        #expect(SplitCalculator(bill: 80, people: 1, preset: .fifteen).tip == 12)
        #expect(SplitCalculator(bill: 80, people: 1, preset: .twenty).tip == 16)
    }

    @Test func sharesTheTotal() {
        let calculator = SplitCalculator(bill: 80, people: 4, preset: .twenty)
        #expect(calculator.total == 96)
        #expect(calculator.perPerson == 24)
    }

    @Test func emptyBillHasNoTip() {
        let calculator = SplitCalculator(bill: 0, people: 3, preset: .twenty)
        #expect(calculator.tip == 0)
        #expect(calculator.perPerson == 0)
    }

    @Test func zeroPeopleCostsNothing() {
        #expect(SplitCalculator(bill: 90, people: 0).perPerson == 0)
    }

    @Test func roundUpRaisesEachShare() {
        let calculator = SplitCalculator(bill: 100, people: 3, preset: .fifteen, roundUp: true)
        #expect(calculator.perPerson == 39)
    }

    @Test func roundUpExtraIsTheSurplus() {
        let calculator = SplitCalculator(bill: 100, people: 3, preset: .fifteen, roundUp: true)
        #expect(calculator.roundUpExtra == 2)
    }

    @Test func roundUpOffKeepsExactShare() {
        let calculator = SplitCalculator(bill: 80, people: 4, preset: .twenty)
        #expect(calculator.perPerson == 24)
        #expect(calculator.roundUpExtra == 0)
    }
}
