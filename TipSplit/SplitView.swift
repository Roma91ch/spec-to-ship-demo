import SwiftUI

struct SplitView: View {
    @State private var billText = ""
    @State private var people = 2

    private var calculator: SplitCalculator {
        SplitCalculator(bill: Decimal(string: billText) ?? 0, people: people)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Bill") {
                    TextField("Amount", text: $billText)
                        .keyboardType(.decimalPad)
                    Stepper("People: \(people)", value: $people, in: 1...20)
                }
                Section("Each pays") {
                    Text(calculator.perPerson, format: .currency(code: "USD"))
                        .font(.title.bold())
                        .accessibilityIdentifier("perPerson")
                }
            }
            .navigationTitle("TipSplit")
        }
    }
}

#Preview {
    SplitView()
}
