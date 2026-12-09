import Foundation

struct PaletteRequest: Equatable {
    var prompt: String
    var adjustment: MoodAdjustment
    var variation: Int
}

struct PaletteGeneration: Equatable {
    var palette: Palette
    var explanation: String
}
