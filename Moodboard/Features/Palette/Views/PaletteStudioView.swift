import SwiftUI

struct PaletteStudioView: View {
    @ObservedObject var viewModel: PaletteViewModel
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        ZStack {
            StudioBackground(tintHex: viewModel.palette?.colors.first { $0.role == .core }?.hex)
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    header
                    MoodPromptField(
                        text: Binding(
                            get: { viewModel.moodText },
                            set: { viewModel.updateMood($0) }
                        ),
                        status: viewModel.statusMessage,
                        onSubmit: { viewModel.generatePalette() }
                    )
                    PaletteControlsView(
                        adjustment: viewModel.adjustment,
                        onGenerate: { viewModel.generatePalette() },
                        onSurprise: { viewModel.surpriseMe() },
                        onAdjustment: { viewModel.select(adjustment: $0) }
                    )
                    paletteBody
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 36)
                .frame(maxWidth: 560)
                .frame(maxWidth: .infinity)
            }
            .scrollDismissesKeyboard(.interactively)
            if let message = viewModel.copyConfirmation {
                VStack {
                    Spacer()
                    CopyBanner(message: message)
                        .padding(.horizontal, 20)
                        .padding(.bottom, 18)
                }
                .transition(reduceMotion ? .opacity : .move(edge: .bottom).combined(with: .opacity))
            }
        }
        .tint(Studio.accent)
        .preferredColorScheme(.light)
        .animation(reduceMotion ? nil : .spring(response: 0.38, dampingFraction: 0.86), value: viewModel.copyConfirmation)
        .animation(reduceMotion ? nil : .spring(response: 0.5, dampingFraction: 0.86), value: viewModel.palette?.id)
        .task(id: viewModel.confirmationID) {
            guard viewModel.copyConfirmation != nil else { return }
            try? await Task.sleep(for: .milliseconds(1600))
            guard !Task.isCancelled else { return }
            viewModel.dismissConfirmation()
        }
        .onChange(of: viewModel.confirmationID) { _, _ in
            guard let message = viewModel.copyConfirmation else { return }
            AccessibilityNotification.Announcement(message).post()
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Moodboard")
                .font(.system(.largeTitle, design: .serif))
                .foregroundStyle(Studio.ink)
                .accessibilityAddTraits(.isHeader)
            Text("Five colors for a feeling.")
                .font(.system(.body, design: .serif))
                .foregroundStyle(Studio.inkSoft)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.top, 12)
    }

    @ViewBuilder
    private var paletteBody: some View {
        if let palette = viewModel.palette {
            VStack(alignment: .leading, spacing: 14) {
                ForEach(Array(palette.colors.enumerated()), id: \.element.id) { index, color in
                    SwatchCard(color: color) {
                        viewModel.copy(color)
                    }
                    .transition(reduceMotion ? .opacity : .opacity.combined(with: .offset(y: 12)))
                    .animation(
                        reduceMotion ? nil : .spring(response: 0.48, dampingFraction: 0.84).delay(Double(index) * 0.04),
                        value: palette.id
                    )
                }
            }
            .accessibilityElement(children: .contain)
            .accessibilityLabel("Palette")

            PaletteExplanationView(text: viewModel.explanation)

            Button(action: { viewModel.copyPalette() }) {
                Text("Copy palette")
            }
            .buttonStyle(StudioSecondaryButtonStyle())
            .accessibilityHint("Copies every color name and hex code")
        } else {
            Text("Describe a mood, then generate a coordinated palette. Tap any swatch to copy its hex.")
                .font(.system(.body, design: .serif))
                .foregroundStyle(Studio.inkSoft)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

#Preview {
    PaletteStudioView(viewModel: AppDependencies.preview())
}
