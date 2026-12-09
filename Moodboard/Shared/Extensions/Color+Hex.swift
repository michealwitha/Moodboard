import SwiftUI

extension Color {
    init(hex: String) {
        let channels = HexColor.parse(hex) ?? RGBChannels(red: 0.5, green: 0.5, blue: 0.5)
        self.init(red: channels.red, green: channels.green, blue: channels.blue)
    }
}
