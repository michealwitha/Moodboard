import Foundation

struct PaletteColor: Equatable, Identifiable {
    var name: String
    var hex: String
    var textHex: String
    var role: SwatchRole

    var id: String { "\(role.rawValue)-\(hex)-\(name)" }

    var spokenHex: String {
        let digits = hex.dropFirst().map { String($0) }.joined(separator: " ")
        return "hex \(digits)"
    }

    var accessibilityLabel: String {
        "\(name), \(role.spokenName), \(spokenHex)"
    }
}
