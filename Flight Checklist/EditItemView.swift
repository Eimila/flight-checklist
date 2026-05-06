import SwiftUI

struct EditItemView: View {
    @EnvironmentObject var store: ChecklistStore
    @Environment(\.dismiss) var dismiss

    let item: ChecklistItem

    @State private var selectedModule: ChecklistModule
    @State private var title: String
    @State private var selectedDate: Date
    @State private var selectedTimePeriod: TimePeriod
    @State private var isRiskItem: Bool

    init(item: ChecklistItem) {
        self.item = item
        _selectedModule = State(initialValue: item.module)
        _title = State(initialValue: item.title)
        _selectedDate = State(initialValue: item.date)
        _selectedTimePeriod = State(initialValue: item.timePeriod)
        _isRiskItem = State(initialValue: item.isRiskItem)
    }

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
            .navigationTitle("编辑检查项")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("取消") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("保存") {
                        store.updateItem(
                            item,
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
        .frame(minWidth: 420, minHeight: 240)
    }
}
