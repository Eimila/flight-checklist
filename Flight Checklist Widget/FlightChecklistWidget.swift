import WidgetKit
import SwiftUI

struct FlightChecklistEntry: TimelineEntry {
    let date: Date
    let completionPercent: Int
    let focusItems: [String]
}

private struct WidgetSnapshot: Codable {
    let completionPercent: Int
    let focusItems: [String]
}

private enum WidgetSnapshotStore {
    static let appGroupIdentifier = "group.com.emily.Flight-Checklist"
    private static let snapshotKey = "flightChecklistWidgetSnapshot"

    static func load() -> WidgetSnapshot? {
        let defaults = UserDefaults(suiteName: appGroupIdentifier) ?? .standard
        guard let data = defaults.data(forKey: snapshotKey) else { return nil }
        return try? JSONDecoder().decode(WidgetSnapshot.self, from: data)
    }
}

struct FlightChecklistProvider: TimelineProvider {
    func placeholder(in context: Context) -> FlightChecklistEntry {
        fallbackEntry()
    }

    func getSnapshot(in context: Context, completion: @escaping (FlightChecklistEntry) -> Void) {
        completion(entry())
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<FlightChecklistEntry>) -> Void) {
        let entry = entry()
        let nextUpdate = Calendar.current.date(byAdding: .hour, value: 1, to: Date()) ?? Date()
        completion(Timeline(entries: [entry], policy: .after(nextUpdate)))
    }

    private func entry() -> FlightChecklistEntry {
        if let snapshot = WidgetSnapshotStore.load() {
            return FlightChecklistEntry(
                date: Date(),
                completionPercent: snapshot.completionPercent,
                focusItems: snapshot.focusItems
            )
        }

        return fallbackEntry()
    }

    private func fallbackEntry() -> FlightChecklistEntry {
        FlightChecklistEntry(
            date: Date(),
            completionPercent: 65,
            focusItems: ["Review database notes", "Submit weekly update", "Drink water"]
        )
    }
}

struct FlightChecklistWidgetView: View {
    let entry: FlightChecklistEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Flight Checklist")
                    .font(.headline)
                Spacer()
                Text("\(entry.completionPercent)%")
                    .font(.headline)
                    .foregroundStyle(.secondary)
            }

            ProgressView(value: Double(entry.completionPercent), total: 100)

            ForEach(entry.focusItems.prefix(3), id: \.self) { item in
                Label(item, systemImage: "circle")
                    .font(.caption)
                    .lineLimit(1)
            }

            Spacer(minLength: 0)
        }
        .padding()
        .containerBackground(.background, for: .widget)
    }
}

struct FlightChecklistWidget: Widget {
    let kind = "FlightChecklistWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: FlightChecklistProvider()) { entry in
            FlightChecklistWidgetView(entry: entry)
        }
        .configurationDisplayName("Today’s Flight Checklist")
        .description("Shows today's checklist progress and current focus items.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

@main
struct FlightChecklistWidgetBundle: WidgetBundle {
    var body: some Widget {
        FlightChecklistWidget()
    }
}
