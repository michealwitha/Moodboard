import SwiftUI

struct StudioBackground: View {
    var tintHex: String?

    var body: some View {
        ZStack {
            Studio.paper
            if let tintHex {
                RadialGradient(
                    colors: [Color(hex: tintHex).opacity(0.34), Color.clear],
                    center: .topTrailing,
                    startRadius: 12,
                    endRadius: 460
                )
            }
            LinearGradient(
                colors: [Color.white.opacity(0.28), Color.clear],
                startPoint: .top,
                endPoint: .center
            )
        }
        .ignoresSafeArea()
    }
}
