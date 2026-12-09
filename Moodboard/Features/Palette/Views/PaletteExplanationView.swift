import SwiftUI

struct PaletteExplanationView: View {
    var text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Why these colors")
                .font(.system(.subheadline, design: .rounded).weight(.semibold))
                .foregroundStyle(Studio.inkSoft)
                .accessibilityAddTraits(.isHeader)
            Text(text)
                .font(.system(.body, design: .serif))
                .foregroundStyle(Studio.ink)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityLabel(text)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
