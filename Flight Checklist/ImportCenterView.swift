import SwiftUI
import UniformTypeIdentifiers

struct ImportCenterView: View {
    @EnvironmentObject var store: ChecklistStore

    @State private var showImporter = false
    @State private var statusMessage = "选择 JSON 或 CSV 文件导入检查项。"
    @State private var isError = false

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            VStack(alignment: .leading, spacing: 6) {
                Text("导入 / Import Center")
                    .font(.largeTitle)
                    .bold()
                Text("支持 JSON 和 CSV，用于从表格或 GPT 生成的数据快速建立 checklist。")
                    .font(.headline)
                    .foregroundStyle(.secondary)
            }

            VStack(alignment: .leading, spacing: 10) {
                Label("JSON: array of checklist items", systemImage: "curlybraces")
                Label("CSV columns: module, title, date, timePeriod, isRiskItem, completed", systemImage: "tablecells")
                Label("Dates support ISO 8601 or yyyy-MM-dd", systemImage: "calendar")
            }
            .font(.subheadline)
            .foregroundStyle(.secondary)

            Button {
                showImporter = true
            } label: {
                Label("选择文件 / Choose File", systemImage: "square.and.arrow.down")
            }
            .buttonStyle(.borderedProminent)
            .accessibilityLabel("选择 JSON 或 CSV 文件导入")

            Text(statusMessage)
                .foregroundStyle(isError ? .red : .secondary)

            Spacer()
        }
        .padding()
        .fileImporter(
            isPresented: $showImporter,
            allowedContentTypes: [.json, .commaSeparatedText, .plainText],
            allowsMultipleSelection: false
        ) { result in
            do {
                guard let url = try result.get().first else { return }
                let count = try store.importItems(from: url)
                statusMessage = "已导入 \(count) 个 checklist items。"
                isError = false
            } catch {
                statusMessage = error.localizedDescription
                isError = true
            }
        }
    }
}
