import Foundation

struct Palette: Equatable, Identifiable {
    var colors: [PaletteColor]
    var prompt: String
    var adjustment: MoodAdjustment
    var variation: Int

    var id: String {
        let hexes = colors.map(\.hex).joined(separator: "-")
        return "\(prompt)|\(adjustment.rawValue)|\(variation)|\(hexes)"
    }

    var clipboardText: String {
        let lines = colors.map { "\($0.name)  \($0.hex)" }
        return (["Moodboard — \(prompt)"] + lines).joined(separator: "\n")
    }
}
