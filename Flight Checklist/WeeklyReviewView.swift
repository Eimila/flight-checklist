import SwiftUI

struct WeeklyReviewView: View {
    @EnvironmentObject var store: ChecklistStore

    var body: some View {
        let review = store.weeklyReview

        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("每周复盘 / Weekly Review")
                        .font(.largeTitle)
                        .bold()
                    Text("本周完成情况、模块分布和健康风险概览。")
                        .font(.headline)
                        .foregroundStyle(.secondary)
                }

                HStack(spacing: 12) {
                    MetricCardView(
                        title: "本周完成率 / Weekly Progress",
                        value: "\(review.completionPercent)%",
                        systemImage: "chart.line.uptrend.xyaxis"
                    )
                    MetricCardView(
                        title: "完成任务 / Completed",
                        value: "\(review.completedCount)/\(review.totalCount)",
                        systemImage: "checkmark.seal"
                    )
                    MetricCardView(
                        title: "风险项 / Risk Items",
                        value: "\(review.completedRiskCount)/\(review.riskCount)",
                        systemImage: "heart.text.square"
                    )
                }

                ProgressView(value: review.completionRate)
                    .accessibilityLabel("本周完成率 \(review.completionPercent)%")

                VStack(alignment: .leading, spacing: 10) {
                    Text("模块分布 / Module Distribution")
                        .font(.title2)
                        .bold()

                    ForEach(ChecklistModule.allCases) { module in
                        HStack {
                            Label(module.rawValue, systemImage: module.systemImage)
                            Spacer()
                            Text("\(review.moduleCounts[module, default: 0])")
                                .foregroundStyle(.secondary)
                        }
                        .padding(.vertical, 6)
                        Divider()
                    }
                }

                if review.totalCount == 0 {
                    Text("本周还没有 checklist 数据。")
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.top, 20)
                }
            }
            .padding()
        }
    }
}
