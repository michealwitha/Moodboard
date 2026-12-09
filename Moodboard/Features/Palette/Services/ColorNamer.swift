import Foundation

protocol ColorNaming {
    func names(for specs: [SwatchSpec], traits: MoodTraits) -> [String]
}

struct ColorNamer: ColorNaming {
    func names(for specs: [SwatchSpec], traits: MoodTraits) -> [String] {
        let adjectives = adjectives(for: traits)
        var used = Set<String>()
        return specs.enumerated().map { index, spec in
            let family = family(hue: spec.color.hue, lightness: spec.color.lightness)
            var chosen = ""
            for step in 0...adjectives.count {
                let adjective = adjectives[(index + step) % adjectives.count]
                let candidate = "\(adjective) \(family)"
                if !used.contains(candidate) {
                    chosen = candidate
                    break
                }
            }
            if chosen.isEmpty {
                chosen = "\(adjectives[index % adjectives.count]) \(family) \(spec.role.spokenName)"
            }
            used.insert(chosen)
            return chosen
        }
    }

    private func adjectives(for traits: MoodTraits) -> [String] {
        var words = traits.nameWords
        if traits.softness >= 0.6 { words.append(contentsOf: ["Hushed", "Gentle", "Misted"]) }
        if traits.drama >= 0.55 { words.append(contentsOf: ["Velvet", "Stark", "Nocturne"]) }
        if traits.warmth >= 0.35 { words.append(contentsOf: ["Candlelit", "Honeyed", "Sunwashed"]) }
        if traits.warmth <= -0.35 { words.append(contentsOf: ["Moonlit", "Harbor", "Frost"]) }
        if traits.energy >= 0.7 { words.append(contentsOf: ["Vivid", "Bright", "Clear"]) }
        if words.count < 5 {
            words.append(contentsOf: ["Quiet", "Studio", "True", "Soft", "Pale"])
        }
        return unique(words)
    }

    private func family(hue: Double, lightness: Double) -> String {
        let band = band(for: HueMath.normalize(hue))
        if lightness >= 0.82 { return band.light }
        if lightness <= 0.30 { return band.dark }
        return band.mid
    }

    private func band(for hue: Double) -> FamilyBand {
        switch hue {
        case 0..<15: return FamilyBand(light: "Blush", mid: "Crimson", dark: "Wine")
        case 15..<32: return FamilyBand(light: "Apricot", mid: "Terracotta", dark: "Brick")
        case 32..<48: return FamilyBand(light: "Cream", mid: "Amber", dark: "Walnut")
        case 48..<70: return FamilyBand(light: "Straw", mid: "Honey", dark: "Caramel")
        case 70..<100: return FamilyBand(light: "Pale Gold", mid: "Olive", dark: "Umber")
        case 100..<140: return FamilyBand(light: "Mist", mid: "Moss", dark: "Pine")
        case 140..<165: return FamilyBand(light: "Foam", mid: "Sage", dark: "Thicket")
        case 165..<190: return FamilyBand(light: "Ice", mid: "Teal", dark: "Lagoon")
        case 190..<215: return FamilyBand(light: "Cloud", mid: "Harbor", dark: "Navy")
        case 215..<245: return FamilyBand(light: "Mist", mid: "Slate", dark: "Ink")
        case 245..<275: return FamilyBand(light: "Wisteria", mid: "Violet", dark: "Plum")
        case 275..<310: return FamilyBand(light: "Powder", mid: "Lilac", dark: "Mulberry")
        case 310..<345: return FamilyBand(light: "Pink", mid: "Orchid", dark: "Berry")
        default: return FamilyBand(light: "Petal", mid: "Rose", dark: "Merlot")
        }
    }

    private func unique(_ words: [String]) -> [String] {
        var seen = Set<String>()
        var result: [String] = []
        for word in words where seen.insert(word).inserted {
            result.append(word)
        }
        return result
    }
}

private struct FamilyBand {
    var light: String
    var mid: String
    var dark: String
}
