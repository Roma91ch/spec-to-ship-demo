import SwiftUI

struct SplitView: View {
    @State private var billText = ""
    @State private var people = 2
    @State private var preset = TipPreset.default
    @State private var roundUp = false

    private var calculator: SplitCalculator {
        SplitCalculator(bill: Decimal(string: billText) ?? 0, people: people, preset: preset, roundUp: roundUp)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Bill") {
                    TextField("Amount", text: $billText)
                        .keyboardType(.decimalPad)
                    Stepper("People: \(people)", value: $people, in: 1...20)
                    Picker("Tip", selection: $preset) {
                        ForEach(TipPreset.allCases, id: \.self) { preset in
                            Text("\(preset.rawValue)%").tag(preset)
                        }
                    }
                    .pickerStyle(.menu)
                    Toggle("Round up", isOn: $roundUp)
                }
                Section("Result") {
                    LabeledContent("Tip") {
                        Text(calculator.tip, format: .currency(code: "USD"))
                    }
                    LabeledContent("Total") {
                        Text(calculator.total, format: .currency(code: "USD"))
                    }
                    LabeledContent("Each pays") {
                        Text(calculator.perPerson, format: .currency(code: "USD"))
                            .font(.title3.bold())
                            .accessibilityIdentifier("perPerson")
                    }
                    if roundUp {
                        LabeledContent("Extra paid") {
                            Text(calculator.roundUpExtra, format: .currency(code: "USD"))
                        }
                    }
                }
            }
            .navigationTitle("TipSplit")
        }
    }
}

#Preview {
    SplitView()
}
