import SwiftUI

struct ReminderBannerView: View {
    let reminder: ReminderState

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: reminder.systemImage)
                .foregroundStyle(reminder.tint)
                .font(.title3)

            VStack(alignment: .leading, spacing: 4) {
                Text(reminder.title)
                    .font(.headline)
                Text(reminder.message)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding(12)
        .background(reminder.tint.opacity(0.12), in: RoundedRectangle(cornerRadius: 8))
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .stroke(reminder.tint.opacity(0.35))
        }
    }
}
