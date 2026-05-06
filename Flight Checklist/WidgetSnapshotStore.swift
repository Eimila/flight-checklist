import Foundation
import WidgetKit

struct WidgetSnapshot: Codable {
    let completionPercent: Int
    let focusItems: [String]
}

enum WidgetSnapshotStore {
    static let appGroupIdentifier = "group.com.emily.Flight-Checklist"
    private static let snapshotKey = "flightChecklistWidgetSnapshot"

    static func save(completionPercent: Int, focusItems: [ChecklistItem]) {
        let snapshot = WidgetSnapshot(
            completionPercent: completionPercent,
            focusItems: focusItems.prefix(3).map(\.title)
        )

        guard let data = try? JSONEncoder().encode(snapshot) else { return }
        let defaults = UserDefaults(suiteName: appGroupIdentifier) ?? .standard
        defaults.set(data, forKey: snapshotKey)
        WidgetCenter.shared.reloadAllTimelines()
    }
}
