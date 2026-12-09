import Foundation

struct MoodCue: Equatable {
    var phrase: String
    var hue: Double?
    var weight: Double
    var warmth: Double
    var energy: Double
    var softness: Double
    var drama: Double
    var label: String
    var words: [String]
}

enum MoodLexicon {
    static let cues: [MoodCue] = [
        cue("cozy", hue: 28, weight: 1.4, warmth: 0.85, energy: 0.28, softness: 0.88, drama: 0.12, label: "amber", words: ["Candlelit", "Hearth", "Woolen"]),
        cue("warm", hue: 32, weight: 1.0, warmth: 0.75, energy: 0.40, softness: 0.45, drama: 0.12, label: "amber", words: ["Sunwashed", "Warm"]),
        cue("rainy", hue: 208, weight: 1.35, warmth: -0.72, energy: 0.22, softness: 0.78, drama: 0.28, label: "slate", words: ["Fogged", "Rainlit", "Drizzle"]),
        cue("rain", hue: 206, weight: 1.15, warmth: -0.70, energy: 0.28, softness: 0.70, drama: 0.35, label: "slate", words: ["Rainlit", "Stormlit"]),
        cue("bookstore", hue: 30, weight: 1.25, warmth: 0.55, energy: 0.32, softness: 0.72, drama: 0.12, label: "amber", words: ["Paperback", "Gilt", "Vellum"]),
        cue("library", hue: 34, weight: 1.1, warmth: 0.40, energy: 0.28, softness: 0.68, drama: 0.10, label: "amber", words: ["Archive", "Vellum"]),
        cue("book", hue: 32, weight: 0.7, warmth: 0.40, energy: 0.30, softness: 0.60, drama: 0.10, label: "amber", words: ["Paperback"]),
        cue("afternoon", hue: 36, weight: 0.45, warmth: 0.25, energy: 0.45, softness: 0.55, drama: 0.08, label: "honey", words: ["Afternoon", "Sunlit"]),
        cue("ocean", hue: 198, weight: 1.2, warmth: -0.55, energy: 0.40, softness: 0.50, drama: 0.20, label: "harbor", words: ["Tideline", "Salt"]),
        cue("sea", hue: 196, weight: 1.15, warmth: -0.50, energy: 0.42, softness: 0.48, drama: 0.18, label: "harbor", words: ["Tideline", "Salt"]),
        cue("harbor", hue: 205, weight: 1.15, warmth: -0.45, energy: 0.30, softness: 0.55, drama: 0.22, label: "harbor", words: ["Harbor", "Tideline"]),
        cue("beach", hue: 40, weight: 1.0, warmth: 0.45, energy: 0.60, softness: 0.40, drama: 0.10, label: "honey", words: ["Sunbleached", "Sand"]),
        cue("forest", hue: 138, weight: 1.2, warmth: -0.10, energy: 0.35, softness: 0.55, drama: 0.15, label: "moss", words: ["Canopy", "Fern"]),
        cue("pine", hue: 150, weight: 1.05, warmth: -0.15, energy: 0.30, softness: 0.50, drama: 0.12, label: "sage", words: ["Pine", "Canopy"]),
        cue("moss", hue: 128, weight: 1.1, warmth: 0.05, energy: 0.30, softness: 0.60, drama: 0.10, label: "moss", words: ["Mossy", "Fern"]),
        cue("sunset", hue: 16, weight: 1.3, warmth: 0.80, energy: 0.55, softness: 0.35, drama: 0.45, label: "terracotta", words: ["Sunset", "Ember"]),
        cue("sunrise", hue: 24, weight: 1.2, warmth: 0.70, energy: 0.60, softness: 0.40, drama: 0.20, label: "amber", words: ["Dawn", "Sunlit"]),
        cue("dusk", hue: 258, weight: 1.2, warmth: -0.15, energy: 0.30, softness: 0.45, drama: 0.50, label: "violet", words: ["Dusk", "Afterglow"]),
        cue("twilight", hue: 262, weight: 1.2, warmth: -0.20, energy: 0.28, softness: 0.50, drama: 0.48, label: "violet", words: ["Twilight", "Afterglow"]),
        cue("night", hue: 248, weight: 1.2, warmth: -0.35, energy: 0.20, softness: 0.35, drama: 0.62, label: "slate", words: ["Midnight", "Nocturne"]),
        cue("midnight", hue: 252, weight: 1.3, warmth: -0.40, energy: 0.15, softness: 0.30, drama: 0.75, label: "slate", words: ["Midnight", "Nocturne"]),
        cue("happy", hue: 46, weight: 1.1, warmth: 0.55, energy: 0.82, softness: 0.25, drama: 0.10, label: "honey", words: ["Joyful", "Sunny"]),
        cue("joy", hue: 48, weight: 1.15, warmth: 0.60, energy: 0.85, softness: 0.22, drama: 0.12, label: "honey", words: ["Joyful", "Sunny"]),
        cue("joyful", hue: 48, weight: 1.15, warmth: 0.60, energy: 0.85, softness: 0.22, drama: 0.12, label: "honey", words: ["Joyful", "Sunny"]),
        cue("sunny", hue: 50, weight: 1.2, warmth: 0.65, energy: 0.80, softness: 0.20, drama: 0.10, label: "honey", words: ["Sunlit", "Marigold"]),
        cue("marigold", hue: 46, weight: 1.05, warmth: 0.60, energy: 0.70, softness: 0.25, drama: 0.12, label: "honey", words: ["Marigold", "Sunlit"]),
        cue("calm", hue: 198, weight: 1.1, warmth: -0.20, energy: 0.22, softness: 0.85, drama: 0.05, label: "harbor", words: ["Calm", "Still"]),
        cue("serene", hue: 190, weight: 1.15, warmth: -0.15, energy: 0.20, softness: 0.90, drama: 0.05, label: "teal", words: ["Serene", "Still"]),
        cue("peaceful", hue: 188, weight: 1.05, warmth: -0.10, energy: 0.22, softness: 0.86, drama: 0.05, label: "teal", words: ["Peaceful", "Still"]),
        cue("romantic", hue: 346, weight: 1.2, warmth: 0.45, energy: 0.40, softness: 0.55, drama: 0.35, label: "rose", words: ["Romantic", "Blush"]),
        cue("romance", hue: 346, weight: 1.15, warmth: 0.45, energy: 0.40, softness: 0.55, drama: 0.35, label: "rose", words: ["Romantic", "Blush"]),
        cue("love", hue: 348, weight: 1.0, warmth: 0.50, energy: 0.45, softness: 0.40, drama: 0.30, label: "rose", words: ["Tender", "Blush"]),
        cue("melancholy", hue: 222, weight: 1.2, warmth: -0.45, energy: 0.18, softness: 0.55, drama: 0.40, label: "slate", words: ["Wistful", "Hushed"]),
        cue("sad", hue: 220, weight: 1.0, warmth: -0.40, energy: 0.15, softness: 0.50, drama: 0.35, label: "slate", words: ["Wistful", "Quiet"]),
        cue("fresh", hue: 150, weight: 1.1, warmth: 0.05, energy: 0.65, softness: 0.35, drama: 0.10, label: "sage", words: ["Fresh", "Dewy"]),
        cue("spring", hue: 142, weight: 1.15, warmth: 0.15, energy: 0.60, softness: 0.45, drama: 0.08, label: "moss", words: ["Spring", "Dewy"]),
        cue("mint", hue: 162, weight: 1.1, warmth: -0.05, energy: 0.55, softness: 0.40, drama: 0.05, label: "sage", words: ["Mint", "Cool"]),
        cue("vintage", hue: 26, weight: 1.1, warmth: 0.45, energy: 0.30, softness: 0.70, drama: 0.15, label: "terracotta", words: ["Vintage", "Faded"]),
        cue("retro", hue: 18, weight: 1.0, warmth: 0.40, energy: 0.50, softness: 0.45, drama: 0.25, label: "terracotta", words: ["Retro", "Faded"]),
        cue("coffee", hue: 24, weight: 1.2, warmth: 0.55, energy: 0.35, softness: 0.40, drama: 0.20, label: "terracotta", words: ["Roasted", "Coffee"]),
        cue("cafe", hue: 28, weight: 1.1, warmth: 0.50, energy: 0.40, softness: 0.50, drama: 0.12, label: "amber", words: ["Cafe", "Roasted"]),
        cue("snow", hue: 206, weight: 1.15, warmth: -0.55, energy: 0.25, softness: 0.75, drama: 0.15, label: "harbor", words: ["Snow", "Frost"]),
        cue("winter", hue: 210, weight: 1.15, warmth: -0.60, energy: 0.22, softness: 0.60, drama: 0.25, label: "slate", words: ["Winter", "Frost"]),
        cue("ice", hue: 192, weight: 1.1, warmth: -0.70, energy: 0.30, softness: 0.45, drama: 0.20, label: "harbor", words: ["Icy", "Frost"]),
        cue("icy", hue: 192, weight: 1.1, warmth: -0.70, energy: 0.30, softness: 0.45, drama: 0.20, label: "harbor", words: ["Icy", "Frost"]),
        cue("desert", hue: 36, weight: 1.15, warmth: 0.70, energy: 0.45, softness: 0.25, drama: 0.30, label: "honey", words: ["Desert", "Sunbaked"]),
        cue("sand", hue: 40, weight: 1.05, warmth: 0.45, energy: 0.35, softness: 0.55, drama: 0.08, label: "honey", words: ["Sandy", "Sunbleached"]),
        cue("lavender", hue: 278, weight: 1.2, warmth: 0.05, energy: 0.30, softness: 0.75, drama: 0.12, label: "lilac", words: ["Lavender", "Dreamy"]),
        cue("dream", hue: 272, weight: 1.0, warmth: 0.00, energy: 0.25, softness: 0.80, drama: 0.20, label: "lilac", words: ["Dreamy", "Hushed"]),
        cue("fire", hue: 8, weight: 1.25, warmth: 0.90, energy: 0.75, softness: 0.10, drama: 0.70, label: "crimson", words: ["Ember", "Fired"]),
        cue("passion", hue: 6, weight: 1.15, warmth: 0.75, energy: 0.70, softness: 0.15, drama: 0.65, label: "crimson", words: ["Vivid", "Ember"]),
        cue("neon", hue: 312, weight: 1.2, warmth: 0.10, energy: 0.95, softness: 0.05, drama: 0.55, label: "orchid", words: ["Neon", "Electric"]),
        cue("electric", hue: 176, weight: 1.15, warmth: -0.20, energy: 0.90, softness: 0.05, drama: 0.45, label: "teal", words: ["Electric", "Vivid"]),
        cue("cyber", hue: 186, weight: 1.1, warmth: -0.35, energy: 0.75, softness: 0.10, drama: 0.50, label: "teal", words: ["Neon", "Circuit"]),
        cue("fog", hue: 210, weight: 1.15, warmth: -0.45, energy: 0.15, softness: 0.85, drama: 0.15, label: "slate", words: ["Fogged", "Veiled"]),
        cue("foggy", hue: 210, weight: 1.15, warmth: -0.45, energy: 0.15, softness: 0.85, drama: 0.15, label: "slate", words: ["Fogged", "Veiled"]),
        cue("mist", hue: 204, weight: 1.1, warmth: -0.40, energy: 0.18, softness: 0.88, drama: 0.10, label: "harbor", words: ["Misted", "Veiled"]),
        cue("storm", hue: 228, weight: 1.25, warmth: -0.55, energy: 0.55, softness: 0.20, drama: 0.85, label: "slate", words: ["Storm", "Thunder"]),
        cue("stormy", hue: 228, weight: 1.25, warmth: -0.55, energy: 0.55, softness: 0.20, drama: 0.85, label: "slate", words: ["Storm", "Thunder"]),
        cue("candle", hue: 30, weight: 1.15, warmth: 0.70, energy: 0.25, softness: 0.70, drama: 0.20, label: "amber", words: ["Candlelit", "Glow"]),
        cue("candlelit", hue: 30, weight: 1.2, warmth: 0.72, energy: 0.25, softness: 0.72, drama: 0.20, label: "amber", words: ["Candlelit", "Glow"]),
        cue("fireplace", hue: 18, weight: 1.2, warmth: 0.80, energy: 0.40, softness: 0.45, drama: 0.40, label: "terracotta", words: ["Hearth", "Ember"]),
        cue("golden", hue: 44, weight: 1.15, warmth: 0.70, energy: 0.55, softness: 0.35, drama: 0.20, label: "honey", words: ["Gilded", "Golden"]),
        cue("peach", hue: 18, weight: 1.0, warmth: 0.55, energy: 0.45, softness: 0.60, drama: 0.10, label: "terracotta", words: ["Peach", "Soft"]),
        cue("coral", hue: 8, weight: 1.05, warmth: 0.50, energy: 0.55, softness: 0.40, drama: 0.15, label: "crimson", words: ["Coral", "Sunlit"]),
        cue("pink", hue: 340, weight: 1.0, warmth: 0.35, energy: 0.45, softness: 0.55, drama: 0.12, label: "rose", words: ["Pink", "Blush"]),
        cue("blue", hue: 216, weight: 1.0, warmth: -0.55, energy: 0.40, softness: 0.35, drama: 0.15, label: "slate", words: ["Blue", "Clear"]),
        cue("green", hue: 142, weight: 1.0, warmth: -0.05, energy: 0.45, softness: 0.40, drama: 0.10, label: "moss", words: ["Green", "Leafy"]),
        cue("purple", hue: 275, weight: 1.0, warmth: 0.00, energy: 0.40, softness: 0.40, drama: 0.25, label: "lilac", words: ["Purple", "Royal"]),
        cue("red", hue: 2, weight: 1.0, warmth: 0.60, energy: 0.60, softness: 0.15, drama: 0.40, label: "crimson", words: ["Red", "Bold"]),
        cue("yellow", hue: 52, weight: 1.0, warmth: 0.55, energy: 0.70, softness: 0.20, drama: 0.15, label: "honey", words: ["Yellow", "Bright"]),
        cue("orange", hue: 26, weight: 1.0, warmth: 0.65, energy: 0.60, softness: 0.25, drama: 0.20, label: "terracotta", words: ["Orange", "Zesty"]),
        cue("teal", hue: 174, weight: 1.05, warmth: -0.25, energy: 0.45, softness: 0.35, drama: 0.12, label: "teal", words: ["Teal", "Clear"]),
        cue("moody", hue: 250, weight: 1.1, warmth: -0.20, energy: 0.25, softness: 0.35, drama: 0.70, label: "violet", words: ["Moody", "Velvet"]),
        cue("noir", hue: 240, weight: 1.2, warmth: -0.45, energy: 0.20, softness: 0.15, drama: 0.85, label: "slate", words: ["Noir", "Ink"]),
        cue("tropical", hue: 164, weight: 1.15, warmth: 0.35, energy: 0.75, softness: 0.25, drama: 0.20, label: "sage", words: ["Tropical", "Lush"]),
        cue("autumn", hue: 22, weight: 1.2, warmth: 0.60, energy: 0.40, softness: 0.40, drama: 0.30, label: "terracotta", words: ["Autumn", "Russet"]),
        cue("fall", hue: 22, weight: 1.0, warmth: 0.55, energy: 0.40, softness: 0.40, drama: 0.28, label: "terracotta", words: ["Autumn", "Russet"]),
        cue("morning", hue: 42, weight: 1.0, warmth: 0.40, energy: 0.55, softness: 0.45, drama: 0.08, label: "honey", words: ["Morning", "Clear"]),
        cue("evening", hue: 20, weight: 1.0, warmth: 0.45, energy: 0.35, softness: 0.45, drama: 0.30, label: "terracotta", words: ["Evening", "Lamplit"]),
        cue("blossom", hue: 348, weight: 1.1, warmth: 0.30, energy: 0.50, softness: 0.65, drama: 0.10, label: "rose", words: ["Blossom", "Petal"]),
        cue("cherry", hue: 352, weight: 1.05, warmth: 0.35, energy: 0.50, softness: 0.45, drama: 0.15, label: "rose", words: ["Cherry", "Petal"]),
        cue("paper", hue: 42, weight: 0.8, warmth: 0.25, energy: 0.30, softness: 0.60, drama: 0.05, label: "honey", words: ["Paper", "Vellum"]),
        cue("ink", hue: 232, weight: 0.9, warmth: -0.35, energy: 0.25, softness: 0.20, drama: 0.45, label: "slate", words: ["Ink", "Penned"]),
        tone("tiny", weight: 0.45, warmth: 0.00, energy: 0.20, softness: 0.75, drama: 0.00, words: ["Tiny", "Quiet"]),
        tone("soft", weight: 0.7, warmth: 0.05, energy: 0.25, softness: 0.90, drama: 0.00, words: ["Soft", "Hushed"]),
        tone("softer", weight: 0.5, warmth: 0.05, energy: 0.20, softness: 0.90, drama: 0.00, words: ["Soft", "Hushed"]),
        tone("bright", weight: 0.7, warmth: 0.10, energy: 0.85, softness: 0.15, drama: 0.10, words: ["Bright", "Clear"]),
        tone("brighter", weight: 0.5, warmth: 0.10, energy: 0.85, softness: 0.15, drama: 0.10, words: ["Bright", "Clear"]),
        tone("dramatic", weight: 0.8, warmth: 0.00, energy: 0.45, softness: 0.10, drama: 0.90, words: ["Stark", "Velvet"]),
        tone("bold", weight: 0.75, warmth: 0.10, energy: 0.70, softness: 0.05, drama: 0.70, words: ["Bold", "Stark"]),
        tone("pastel", weight: 0.8, warmth: 0.10, energy: 0.35, softness: 0.95, drama: 0.05, words: ["Pastel", "Powder"]),
        tone("muted", weight: 0.7, warmth: 0.00, energy: 0.30, softness: 0.80, drama: 0.10, words: ["Muted", "Dusty"]),
        tone("vivid", weight: 0.75, warmth: 0.10, energy: 0.90, softness: 0.05, drama: 0.35, words: ["Vivid", "Electric"]),
        tone("dark", weight: 0.6, warmth: -0.10, energy: 0.25, softness: 0.20, drama: 0.65, words: ["Dark", "Deep"]),
        tone("light", weight: 0.5, warmth: 0.05, energy: 0.50, softness: 0.55, drama: 0.05, words: ["Light", "Airy"]),
        tone("quiet", weight: 0.6, warmth: 0.00, energy: 0.15, softness: 0.70, drama: 0.05, words: ["Quiet", "Hushed"]),
        tone("gentle", weight: 0.55, warmth: 0.10, energy: 0.25, softness: 0.85, drama: 0.05, words: ["Gentle", "Hushed"]),
        tone("intense", weight: 0.7, warmth: 0.20, energy: 0.80, softness: 0.05, drama: 0.80, words: ["Intense", "Stark"])
    ]

    private static func cue(
        _ phrase: String,
        hue: Double,
        weight: Double,
        warmth: Double,
        energy: Double,
        softness: Double,
        drama: Double,
        label: String,
        words: [String]
    ) -> MoodCue {
        MoodCue(
            phrase: phrase,
            hue: hue,
            weight: weight,
            warmth: warmth,
            energy: energy,
            softness: softness,
            drama: drama,
            label: label,
            words: words
        )
    }

    private static func tone(
        _ phrase: String,
        weight: Double,
        warmth: Double,
        energy: Double,
        softness: Double,
        drama: Double,
        words: [String]
    ) -> MoodCue {
        MoodCue(
            phrase: phrase,
            hue: nil,
            weight: weight,
            warmth: warmth,
            energy: energy,
            softness: softness,
            drama: drama,
            label: phrase,
            words: words
        )
    }
}
