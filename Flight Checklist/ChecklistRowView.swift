import SwiftUI

struct ChecklistRowView: View {
    @EnvironmentObject var store: ChecklistStore

    let item: ChecklistItem
    let onEdit: () -> Void

    var body: some View {
        HStack {
            Button {
                store.toggleItem(item)
            } label: {
                Image(systemName: item.completed ? "checkmark.circle.fill" : "circle")
            }
            .buttonStyle(.plain)
            .accessibilityLabel(item.completed ? "标记为未完成 \(item.title)" : "标记为完成 \(item.title)")

            Text(item.title)
                .strikethrough(item.completed)
                .foregroundStyle(item.completed ? .secondary : .primary)

            if item.isRiskItem {
                Image(systemName: "exclamationmark.triangle.fill")
                    .foregroundStyle(.orange)
                    .help("风险项 / Risk item")
            }

            Spacer()

            VStack(alignment: .trailing) {
                Text(item.module.rawValue)
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Text(item.timePeriod.rawValue)
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
            }

            Button {
                onEdit()
            } label: {
                Image(systemName: "pencil")
            }
            .buttonStyle(.plain)
            .help("编辑检查项 / Edit item")
            .accessibilityLabel("编辑 \(item.title)")

            Button(role: .destructive) {
                store.deleteItem(item)
            } label: {
                Image(systemName: "trash")
            }
            .buttonStyle(.plain)
            .help("删除检查项 / Delete item")
            .accessibilityLabel("删除 \(item.title)")
        }
        .padding(.vertical, 4)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(item.title)，\(item.completed ? "已完成" : "未完成")，\(item.module.rawValue)")
    }
}
