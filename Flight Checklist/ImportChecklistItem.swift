import Foundation

struct ImportChecklistItem: Decodable {
    var module: ChecklistModule
    var title: String
    var completed: Bool?
    var isRiskItem: Bool?
    var date: Date?
    var timePeriod: TimePeriod?

    var checklistItem: ChecklistItem {
        ChecklistItem(
            module: module,
            title: title,
            completed: completed ?? false,
            isRiskItem: isRiskItem ?? false,
            date: date ?? Date(),
            timePeriod: timePeriod ?? .morning
        )
    }
}
