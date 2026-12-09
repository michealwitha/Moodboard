import SwiftUI

struct StudioPrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        StudioPressableLabel(configuration: configuration, fill: Studio.ink, foreground: Studio.onInk, bordered: false)
    }
}

struct StudioSecondaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        StudioPressableLabel(configuration: configuration, fill: Studio.card, foreground: Studio.ink, bordered: true)
    }
}

struct StudioChipButtonStyle: ButtonStyle {
    var isSelected: Bool

    func makeBody(configuration: Configuration) -> some View {
        StudioChipLabel(configuration: configuration, isSelected: isSelected)
    }
}

private struct StudioPressableLabel: View {
    let configuration: ButtonStyleConfiguration
    let fill: Color
    let foreground: Color
    let bordered: Bool
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        configuration.label
            .font(.system(.headline, design: .rounded))
            .foregroundStyle(foreground)
            .frame(maxWidth: .infinity, minHeight: 52)
            .background(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(fill)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .stroke(bordered ? Studio.line : Color.clear, lineWidth: 1)
            )
            .opacity(configuration.isPressed ? 0.84 : 1)
            .scaleEffect(configuration.isPressed && !reduceMotion ? 0.985 : 1)
            .animation(reduceMotion ? nil : .easeOut(duration: 0.15), value: configuration.isPressed)
    }
}

private struct StudioChipLabel: View {
    let configuration: ButtonStyleConfiguration
    let isSelected: Bool
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        configuration.label
            .font(.system(.subheadline, design: .rounded).weight(.semibold))
            .foregroundStyle(isSelected ? Studio.onInk : Studio.ink)
            .padding(.horizontal, 16)
            .frame(minHeight: 44)
            .background(
                Capsule(style: .continuous)
                    .fill(isSelected ? Studio.ink : Studio.chip)
            )
            .overlay(
                Capsule(style: .continuous)
                    .stroke(isSelected ? Color.clear : Studio.line, lineWidth: 1)
            )
            .opacity(configuration.isPressed ? 0.84 : 1)
            .scaleEffect(configuration.isPressed && !reduceMotion ? 0.98 : 1)
    }
}
