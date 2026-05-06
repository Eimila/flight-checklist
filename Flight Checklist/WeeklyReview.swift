import Foundation

struct WeeklyReview {
    let totalCount: Int
    let completedCount: Int
    let moduleCounts: [ChecklistModule: Int]
    let riskCount: Int
    let completedRiskCount: Int

    var completionRate: Double {
        guard totalCount > 0 else { return 0 }
        return Double(completedCount) / Double(totalCount)
    }

    var completionPercent: Int {
        Int((completionRate * 100).rounded())
    }
}
