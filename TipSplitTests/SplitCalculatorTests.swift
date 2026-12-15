import Testing
@testable import TipSplit

struct SplitCalculatorTests {
    @Test func dividesBillEvenly() {
        #expect(SplitCalculator(bill: 90, people: 3).perPerson == 30)
    }

    @Test func zeroPeopleCostsNothing() {
        #expect(SplitCalculator(bill: 90, people: 0).perPerson == 0)
    }
}
