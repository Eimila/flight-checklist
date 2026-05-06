import SwiftUI

struct ChecklistDetailView: View {
    @EnvironmentObject var store: ChecklistStore

    let onEdit: (ChecklistItem) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 6) {
                Text(store.checklistTitle)
                    .font(.largeTitle)
                    .bold()
                Text("当前时间段：\(store.currentTimePeriod.rawValue)")
                    .font(.headline)
                    .foregroundStyle(.secondary)
            }

            if let reminder = store.healthRiskAlert {
                ReminderBannerView(reminder: reminder)
            }

            if let reminder = store.mentalCareReminder {
                ReminderBannerView(reminder: reminder)
            }

            HStack {
                Text("当前时段事项 / Current Focus")
                    .font(.title3)
                    .bold()

                Spacer()

                Text("\(store.todayCompletedCount)/\(store.todayItems.count) · \(store.todayCompletionPercent)%")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            if store.currentPeriodItems.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    Image(systemName: "checkmark.seal")
                        .font(.largeTitle)
                        .foregroundStyle(.secondary)
                    Text("当前时间段没有事项 / No items for this time period")
                        .font(.headline)
                    Text("保持当前节奏，下一段再继续。")
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            } else {
                ScrollView {
                    VStack(spacing: 6) {
                        ForEach(store.currentPeriodItems) { item in
                            ChecklistRowView(item: item) {
                                onEdit(item)
                            }
                            Divider()
                        }
                    }
                }
            }
        }
        .padding()
    }
}
