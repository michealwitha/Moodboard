import SwiftUI

struct SwatchCard: View {
    var color: PaletteColor
    var onCopy: () -> Void
    @ScaledMetric(relativeTo: .title3) private var minHeight: CGFloat = 118

    var body: some View {
        Button(action: onCopy) {
            VStack(alignment: .leading, spacing: 6) {
                Text(color.name)
                    .font(.system(.title3, design: .serif))
                    .fixedSize(horizontal: false, vertical: true)
                Text(color.hex)
                    .font(.system(.subheadline, design: .monospaced))
            }
            .foregroundStyle(Color(hex: color.textHex))
            .frame(maxWidth: .infinity, minHeight: minHeight, alignment: .bottomLeading)
            .padding(20)
            .background(
                RoundedRectangle(cornerRadius: 26, style: .continuous)
                    .fill(Color(hex: color.hex))
            )
        }
        .buttonStyle(.plain)
        .accessibilityLabel(color.accessibilityLabel)
        .accessibilityHint("Copies the hex code")
    }
}
