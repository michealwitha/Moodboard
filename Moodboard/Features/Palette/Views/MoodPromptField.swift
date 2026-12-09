import SwiftUI

struct MoodPromptField: View {
    @Binding var text: String
    var status: String?
    var onSubmit: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Mood")
                .font(.system(.subheadline, design: .rounded).weight(.semibold))
                .foregroundStyle(Studio.inkSoft)
            TextField(
                "cozy, or a rainy afternoon at a tiny bookstore",
                text: $text,
                axis: .vertical
            )
            .lineLimit(1...4)
            .font(.system(.title3, design: .serif))
            .foregroundStyle(Studio.ink)
            .submitLabel(.go)
            .onSubmit(onSubmit)
            .accessibilityLabel("Mood, feeling, or scene")
            if let status {
                Text(status)
                    .font(.system(.footnote, design: .rounded))
                    .foregroundStyle(Studio.accent)
                    .fixedSize(horizontal: false, vertical: true)
                    .accessibilityLabel(status)
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .fill(Studio.card)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .stroke(Studio.line, lineWidth: 1)
        )
    }
}
