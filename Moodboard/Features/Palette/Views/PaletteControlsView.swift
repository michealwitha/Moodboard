import SwiftUI

struct PaletteControlsView: View {
    var adjustment: MoodAdjustment
    var onGenerate: () -> Void
    var onSurprise: () -> Void
    var onAdjustment: (MoodAdjustment) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Button(action: onGenerate) {
                Text("Generate palette")
            }
            .buttonStyle(StudioPrimaryButtonStyle())
            .accessibilityHint("Creates five colors from the mood")

            Button(action: onSurprise) {
                Text("Surprise me")
            }
            .buttonStyle(StudioSecondaryButtonStyle())
            .accessibilityHint("Fills in a scene and generates a palette")

            VStack(alignment: .leading, spacing: 8) {
                Text("Adjust")
                    .font(.system(.subheadline, design: .rounded).weight(.semibold))
                    .foregroundStyle(Studio.inkSoft)
                FlowLayout(spacing: 8) {
                    ForEach(MoodAdjustment.controls) { item in
                        Button(title(for: item)) {
                            onAdjustment(item)
                        }
                        .buttonStyle(StudioChipButtonStyle(isSelected: adjustment == item))
                        .accessibilityLabel(title(for: item))
                        .accessibilityHint(hint(for: item))
                        .accessibilityAddTraits(adjustment == item ? .isSelected : [])
                    }
                }
                .accessibilityElement(children: .contain)
                .accessibilityLabel("Mood adjustments")
            }
        }
    }

    private func title(for adjustment: MoodAdjustment) -> String {
        switch adjustment {
        case .none:
            return "Original"
        case .brighter:
            return "Brighter"
        case .softer:
            return "Softer"
        case .moreDramatic:
            return "More dramatic"
        }
    }

    private func hint(for adjustment: MoodAdjustment) -> String {
        switch adjustment {
        case .none:
            return "Clears the mood adjustment"
        case .brighter:
            return "Lifts the palette into clearer light"
        case .softer:
            return "Quiets the chroma of the palette"
        case .moreDramatic:
            return "Stretches the palette from light to dark"
        }
    }
}
