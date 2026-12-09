import Foundation

struct HueHit: Equatable {
    var hue: Double
    var weight: Double
    var label: String
    var position: Int
}

struct MoodTraits: Equatable {
    var warmth: Double
    var energy: Double
    var softness: Double
    var drama: Double
    var subjectHue: Double
    var subjectLabel: String
    var subjectFromCue: Bool
    var atmosphereHue: Double?
    var atmosphereLabel: String?
    var keywords: [String]
    var nameWords: [String]
    var usedFallbackHue: Bool
}
