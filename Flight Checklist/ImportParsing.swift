import Foundation

enum ImportError: LocalizedError {
    case unsupportedFileType
    case invalidCSV

    var errorDescription: String? {
        switch self {
        case .unsupportedFileType:
            return "Only JSON and CSV files are supported."
        case .invalidCSV:
            return "CSV rows must include module and title columns."
        }
    }
}

extension ChecklistModule {
    static func importValue(_ value: String?) -> ChecklistModule? {
        guard let value else { return nil }
        let normalized = value.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()

        if normalized.contains("school") || normalized.contains("学校") {
            return .school
        }
        if normalized.contains("work") || normalized.contains("工作") {
            return .work
        }
        if normalized.contains("physical") || normalized.contains("身体") || normalized.contains("health") {
            return .physicalHealth
        }
        if normalized.contains("mental") || normalized.contains("心理") {
            return .mentalHealth
        }

        return ChecklistModule.allCases.first { $0.rawValue.lowercased() == normalized }
    }
}

extension TimePeriod {
    static func importValue(_ value: String?) -> TimePeriod? {
        guard let value else { return nil }
        let normalized = value.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()

        if normalized.contains("morning") || normalized.contains("早") {
            return .morning
        }
        if normalized.contains("afternoon") || normalized.contains("午") {
            return .afternoon
        }
        if normalized.contains("evening") || normalized.contains("晚") {
            return .evening
        }

        return TimePeriod.allCases.first { $0.rawValue.lowercased() == normalized }
    }
}

extension Bool {
    static func importValue(_ value: String?) -> Bool? {
        guard let value else { return nil }
        let normalized = value.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()

        if ["true", "yes", "y", "1", "done", "completed", "是", "已完成"].contains(normalized) {
            return true
        }
        if ["false", "no", "n", "0", "未完成", "否"].contains(normalized) {
            return false
        }

        return nil
    }
}

extension Date {
    static func importValue(_ value: String?) -> Date? {
        guard let value else { return nil }
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)

        let isoFormatter = ISO8601DateFormatter()
        if let date = isoFormatter.date(from: trimmed) {
            return date
        }

        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")

        for format in ["yyyy-MM-dd", "dd/MM/yyyy", "MM/dd/yyyy"] {
            formatter.dateFormat = format
            if let date = formatter.date(from: trimmed) {
                return date
            }
        }

        return nil
    }
}
