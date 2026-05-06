import Foundation

enum ChecklistModule: String, CaseIterable, Codable, Hashable, Identifiable {
    case school = "学校 / School"
    case work = "工作 / Work"
    case physicalHealth = "身体健康 / Physical Health"
    case mentalHealth = "心理健康 / Mental Health"

    var id: String { rawValue }

    var systemImage: String {
        switch self {
        case .school:
            return "graduationcap"
        case .work:
            return "briefcase"
        case .physicalHealth:
            return "heart.text.square"
        case .mentalHealth:
            return "sun.max"
        }
    }
}

enum TimePeriod: String, CaseIterable, Codable, Hashable, Identifiable {
    case morning = "早上 / Morning"
    case afternoon = "下午 / Afternoon"
    case evening = "晚上 / Evening"

    var id: String { rawValue }
}

enum SidebarSelection: Hashable, Identifiable {
    case today
    case all
    case importCenter
    case weeklyReview
    case module(ChecklistModule)

    var id: String {
        switch self {
        case .today:
            return "today"
        case .all:
            return "all"
        case .importCenter:
            return "import"
        case .weeklyReview:
            return "weekly-review"
        case .module(let module):
            return module.id
        }
    }

    var title: String {
        switch self {
        case .today:
            return "今日总览 / Today Overview"
        case .all:
            return "全部 / All"
        case .importCenter:
            return "导入 / Import Center"
        case .weeklyReview:
            return "每周复盘 / Weekly Review"
        case .module(let module):
            return module.rawValue
        }
    }

    var systemImage: String {
        switch self {
        case .today:
            return "checklist.checked"
        case .all:
            return "tray.full"
        case .importCenter:
            return "square.and.arrow.down"
        case .weeklyReview:
            return "calendar.badge.clock"
        case .module(let module):
            return module.systemImage
        }
    }
}

struct ChecklistItem: Codable, Identifiable, Equatable {
    let id: UUID
    var module: ChecklistModule
    var title: String
    var completed: Bool
    var isRiskItem: Bool
    var date: Date
    var timePeriod: TimePeriod

    init(
        id: UUID = UUID(),
        module: ChecklistModule,
        title: String,
        completed: Bool = false,
        isRiskItem: Bool = false,
        date: Date = Date(),
        timePeriod: TimePeriod = .morning
    ) {
        self.id = id
        self.module = module
        self.title = title
        self.completed = completed
        self.isRiskItem = isRiskItem
        self.date = date
        self.timePeriod = timePeriod
    }
}
