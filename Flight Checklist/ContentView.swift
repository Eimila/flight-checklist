import SwiftUI

struct ContentView: View {
    @EnvironmentObject var store: ChecklistStore
    @State private var showAddItemSheet = false
    @State private var editingItem: ChecklistItem?

    var body: some View {
        NavigationSplitView {
            List {
                Section {
                    SidebarButtonView(
                        selection: .today,
                        currentSelection: store.selectedSection
                    ) {
                        store.selectedSection = .today
                    }

                    SidebarButtonView(
                        selection: .all,
                        currentSelection: store.selectedSection
                    ) {
                        store.selectedSection = .all
                    }

                    SidebarButtonView(
                        selection: .weeklyReview,
                        currentSelection: store.selectedSection
                    ) {
                        store.selectedSection = .weeklyReview
                    }

                    SidebarButtonView(
                        selection: .importCenter,
                        currentSelection: store.selectedSection
                    ) {
                        store.selectedSection = .importCenter
                    }
                }

                Section("Modules") {
                    ForEach(ChecklistModule.allCases) { module in
                        SidebarButtonView(
                            selection: .module(module),
                            currentSelection: store.selectedSection
                        ) {
                            store.selectedSection = .module(module)
                        }
                    }
                }
            }
            .navigationTitle("Flight Checklist")
            .listStyle(.sidebar)
        } detail: {
            Group {
                if store.selectedSection == .today {
                    TodayOverviewView { item in
                        editingItem = item
                    }
                } else if store.selectedSection == .weeklyReview {
                    WeeklyReviewView()
                } else if store.selectedSection == .importCenter {
                    ImportCenterView()
                } else {
                    ChecklistDetailView { item in
                        editingItem = item
                    }
                }
            }
            .toolbar {
                ToolbarItem {
                    Button {
                        showAddItemSheet = true
                    } label: {
                        Label("新增检查项 / Add Item", systemImage: "plus")
                    }
                    .accessibilityLabel("新增检查项")
                }
            }
        }
        .sheet(isPresented: $showAddItemSheet) {
            AddItemView()
                .environmentObject(store)
        }
        .sheet(item: $editingItem) { item in
            EditItemView(item: item)
                .environmentObject(store)
        }
    }
}

private struct SidebarButtonView: View {
    let selection: SidebarSelection
    let currentSelection: SidebarSelection
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Label(selection.title, systemImage: selection.systemImage)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.vertical, 5)
                .padding(.horizontal, 8)
                .background(
                    currentSelection == selection
                    ? Color.accentColor.opacity(0.18)
                    : Color.clear,
                    in: RoundedRectangle(cornerRadius: 6)
                )
        }
        .buttonStyle(.plain)
        .accessibilityLabel(selection.title)
    }
}
