import SwiftUI

struct TodayOverviewView: View {
    @EnvironmentObject var store: ChecklistStore

    let onEdit: (ChecklistItem) -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Today’s Flight Checklist")
                        .font(.largeTitle)
                        .bold()
                    Text("当前时间段：\(store.currentTimePeriod.rawValue)")
                        .font(.headline)
                        .foregroundStyle(.secondary)
                }

                HStack(spacing: 12) {
                    MetricCardView(
                        title: "完成率 / Progress",
                        value: "\(store.todayCompletionPercent)%",
                        systemImage: "chart.pie"
                    )
                    MetricCardView(
                        title: "今日任务 / Today",
                        value: "\(store.todayCompletedCount)/\(store.todayItems.count)",
                        systemImage: "checklist"
                    )
                    MetricCardView(
                        title: "当前时段 / Now",
                        value: "\(store.currentPeriodItems.count)",
                        systemImage: "clock"
                    )
                }

                ProgressView(value: store.todayCompletionRate)
                    .accessibilityLabel("今日完成率 \(store.todayCompletionPercent)%")

                if let reminder = store.healthRiskAlert {
                    ReminderBannerView(reminder: reminder)
                }

                if let reminder = store.mentalCareReminder {
                    ReminderBannerView(reminder: reminder)
                }

                VStack(alignment: .leading, spacing: 10) {
                    Text("当前时段重点 / Current Focus")
                        .font(.title2)
                        .bold()

                    if store.currentPeriodItems.isEmpty {
                        Text("当前时间段没有事项 / No items for this time period")
                            .foregroundStyle(.secondary)
                            .padding(.vertical, 8)
                    } else {
                        ForEach(store.currentPeriodItems) { item in
                            ChecklistRowView(item: item) {
                                onEdit(item)
                            }
                        }
                    }
                }
            }
            .padding()
        }
    }
}

struct MetricCardView: View {
    let title: String
    let value: String
    let systemImage: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: systemImage)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.title)
                .bold()
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(.quaternary.opacity(0.35), in: RoundedRectangle(cornerRadius: 8))
    }
}
