import Foundation
import Combine
import SwiftUI

final class ChecklistStore: ObservableObject {
    @Published var selectedSection: SidebarSelection
    @Published private(set) var items: [ChecklistItem] {
        didSet {
            saveItems()
        }
    }

    private let fileURL: URL

    init(fileURL: URL? = nil) {
        self.selectedSection = .today
        self.fileURL = fileURL ?? Self.defaultFileURL
        self.items = Self.loadItems(from: self.fileURL) ?? Self.defaultItems
    }

    func toggleItem(_ item: ChecklistItem) {
        guard let index = items.firstIndex(where: { $0.id == item.id }) else { return }
        items[index].completed.toggle()
    }

    func addItem(
        module: ChecklistModule,
        title: String,
        date: Date,
        timePeriod: TimePeriod,
        isRiskItem: Bool = false
    ) {
        let newItem = ChecklistItem(
            module: module,
            title: title,
            completed: false,
            isRiskItem: isRiskItem,
            date: date,
            timePeriod: timePeriod
        )
        items.append(newItem)
    }

    func updateItem(
        _ item: ChecklistItem,
        module: ChecklistModule,
        title: String,
        date: Date,
        timePeriod: TimePeriod,
        isRiskItem: Bool
    ) {
        guard let index = items.firstIndex(where: { $0.id == item.id }) else { return }
        items[index].module = module
        items[index].title = title
        items[index].date = date
        items[index].timePeriod = timePeriod
        items[index].isRiskItem = isRiskItem
    }

    func deleteItem(_ item: ChecklistItem) {
        items.removeAll { $0.id == item.id }
    }

    var filteredItems: [ChecklistItem] {
        switch selectedSection {
        case .today, .all:
            return items
        case .module(let module):
            return items.filter { $0.module == module }
        }
    }

    var checklistTitle: String {
        selectedSection.title
    }

    var currentTimePeriod: TimePeriod {
        let hour = Calendar.current.component(.hour, from: Date())

        switch hour {
        case 5..<12:
            return .morning
        case 12..<18:
            return .afternoon
        default:
            return .evening
        }
    }

    var currentPeriodItems: [ChecklistItem] {
        filteredItems.filter { item in
            Calendar.current.isDate(item.date, inSameDayAs: Date()) &&
            item.timePeriod == currentTimePeriod
        }
    }

    var todayItems: [ChecklistItem] {
        items.filter { Calendar.current.isDate($0.date, inSameDayAs: Date()) }
    }

    var todayCompletedCount: Int {
        todayItems.filter(\.completed).count
    }

    var todayCompletionRate: Double {
        guard !todayItems.isEmpty else { return 0 }
        return Double(todayCompletedCount) / Double(todayItems.count)
    }

    var todayCompletionPercent: Int {
        Int((todayCompletionRate * 100).rounded())
    }

    var activeRiskItems: [ChecklistItem] {
        todayItems.filter { $0.module == .physicalHealth && $0.isRiskItem && $0.completed }
    }

    var healthRiskAlert: ReminderState? {
        switch activeRiskItems.count {
        case 0:
            return nil
        case 1:
            return ReminderState(
                title: "身体风险提醒 / Health Check",
                message: "今天有 1 个风险项被标记，稍微照顾一下身体。",
                systemImage: "exclamationmark.triangle",
                tint: .yellow
            )
        case 2:
            return ReminderState(
                title: "身体风险提醒 / Health Check",
                message: "今天已有 2 个风险项组合，请避免继续叠加刺激。",
                systemImage: "exclamationmark.triangle.fill",
                tint: .orange
            )
        default:
            return ReminderState(
                title: "红色预警 / Red Alert",
                message: "今天已有 \(activeRiskItems.count) 个风险项组合，建议优先休息和补水。",
                systemImage: "cross.case.fill",
                tint: .red
            )
        }
    }

    var mentalCareReminder: ReminderState? {
        guard currentTimePeriod == .evening else { return nil }

        let coreItems = todayItems.filter { item in
            item.module == .mentalHealth &&
            (item.title.contains("喝水") ||
             item.title.contains("晒太阳") ||
             item.title.contains("朋友") ||
             item.title.localizedCaseInsensitiveContains("water") ||
             item.title.localizedCaseInsensitiveContains("sun") ||
             item.title.localizedCaseInsensitiveContains("friend"))
        }

        guard coreItems.count >= 2 else { return nil }
        let incompleteCount = coreItems.filter { !$0.completed }.count
        guard incompleteCount >= 2 else { return nil }

        return ReminderState(
            title: "心理健康轻提醒 / Mental Care",
            message: "晚上可以补一个简单动作，今天先完成一点点也可以。",
            systemImage: "moon.stars",
            tint: .blue
        )
    }

    private func saveItems() {
        do {
            try FileManager.default.createDirectory(
                at: fileURL.deletingLastPathComponent(),
                withIntermediateDirectories: true
            )

            let encoder = JSONEncoder()
            encoder.dateEncodingStrategy = .iso8601
            encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
            let data = try encoder.encode(items)
            try data.write(to: fileURL, options: [.atomic])
        } catch {
            assertionFailure("Failed to save checklist items: \(error.localizedDescription)")
        }
    }

    private static func loadItems(from fileURL: URL) -> [ChecklistItem]? {
        guard FileManager.default.fileExists(atPath: fileURL.path) else { return nil }

        do {
            let data = try Data(contentsOf: fileURL)
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601
            return try decoder.decode([ChecklistItem].self, from: data)
        } catch {
            assertionFailure("Failed to load checklist items: \(error.localizedDescription)")
            return nil
        }
    }

    private static var defaultFileURL: URL {
        let supportDirectory = FileManager.default.urls(
            for: .applicationSupportDirectory,
            in: .userDomainMask
        )[0]

        return supportDirectory
            .appendingPathComponent("Flight Checklist", isDirectory: true)
            .appendingPathComponent("checklist-items.json")
    }

    private static let defaultItems: [ChecklistItem] = [
        ChecklistItem(module: .school, title: "复习 1NF", timePeriod: .morning),
        ChecklistItem(module: .school, title: "完成 Java 作业 Part 1", timePeriod: .afternoon),
        ChecklistItem(module: .work, title: "审核周报", timePeriod: .morning),

        ChecklistItem(module: .physicalHealth, title: "喝咖啡", isRiskItem: true, timePeriod: .morning),
        ChecklistItem(module: .physicalHealth, title: "空腹", isRiskItem: true, timePeriod: .morning),
        ChecklistItem(module: .physicalHealth, title: "喝冰饮", isRiskItem: true, timePeriod: .afternoon),
        ChecklistItem(module: .physicalHealth, title: "吃辣", isRiskItem: true, timePeriod: .evening),

        ChecklistItem(module: .mentalHealth, title: "晒太阳 10 分钟", timePeriod: .afternoon)
    ]
}
