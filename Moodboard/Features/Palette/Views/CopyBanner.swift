import SwiftUI

struct CopyBanner: View {
    var message: String

    var body: some View {
        Label(message, systemImage: "checkmark")
            .font(.system(.subheadline, design: .rounded).weight(.semibold))
            .foregroundStyle(Studio.onInk)
            .padding(.horizontal, 16)
            .frame(minHeight: 44)
            .background(Capsule(style: .continuous).fill(Studio.ink))
            .shadow(color: Studio.ink.opacity(0.16), radius: 16, y: 8)
            .accessibilityHidden(true)
    }
}
