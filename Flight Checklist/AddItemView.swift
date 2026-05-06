import SwiftUI

struct AddItemView: View {
    @EnvironmentObject var store: ChecklistStore
    @Environment(\.dismiss) var dismiss

    @State private var selectedModule: ChecklistModule = .school
    @State private var title: String = ""
    @State private var selectedDate: Date = Date()
    @State private var selectedTimePeriod: TimePeriod = .morning
    @State private var isRiskItem: Bool = false

    var body: some View {
        NavigationStack {
            Form {
                Picker("模块 / Module", selection: $selectedModule) {
                    ForEach(ChecklistModule.allCases) { module in
                        Text(module.rawValue).tag(module)
                    }
                }

                TextField("标题 / Title", text: $title)

                DatePicker("日期 / Date", selection: $selectedDate, displayedComponents: .date)

                Picker("时间段 / Time Period", selection: $selectedTimePeriod) {
                    ForEach(TimePeriod.allCases) { period in
                        Text(period.rawValue).tag(period)
                    }
                }

                Toggle("风险项 / Risk Item", isOn: $isRiskItem)
            }
            .padding()
            .navigationTitle("新增检查项")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("取消") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("保存") {
                        store.addItem(
                            module: selectedModule,
                            title: title.trimmingCharacters(in: .whitespacesAndNewlines),
                            date: selectedDate,
                            timePeriod: selectedTimePeriod,
                            isRiskItem: isRiskItem
                        )
                        dismiss()
                    }
                    .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
        .frame(minWidth: 420, minHeight: 220)
    }
}
