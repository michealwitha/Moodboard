import Foundation

protocol ExplanationComposing {
    func explain(prompt: String, traits: MoodTraits, adjustment: MoodAdjustment) -> String
}

struct ExplanationComposer: ExplanationComposing {
    func explain(prompt: String, traits: MoodTraits, adjustment: MoodAdjustment) -> String {
        let lead = leadSentence(prompt: prompt, traits: traits)
        guard let extra = adjustmentSentence(adjustment) else { return lead }
        return "\(lead) \(extra)"
    }

    private func leadSentence(prompt: String, traits: MoodTraits) -> String {
        let scene = quoted(prompt)
        if traits.keywords.isEmpty {
            return "\(scene) does not match a known mood, so these five colors are a stable analogous harmony drawn from the words themselves."
        }
        if let atmosphere = traits.atmosphereLabel, traits.subjectFromCue {
            return "\(scene) holds \(traits.subjectLabel) against \(atmosphere), so the palette pairs those families: a light ground from the atmosphere, and a core and anchor from the subject."
        }
        if traits.subjectFromCue {
            return "\(scene) feels \(tone(traits)), so the five colors stay in a close \(traits.subjectLabel) family, from a pale ground to a deeper anchor."
        }
        return "\(scene) feels \(tone(traits)), so the five colors stay in a close analogous set, from a pale ground to a deeper anchor."
    }

    private func tone(_ traits: MoodTraits) -> String {
        if traits.warmth > 0.35 && traits.softness > 0.55 { return "warm and soft" }
        if traits.warmth > 0.35 && traits.energy > 0.65 { return "warm and lively" }
        if traits.warmth < -0.35 && traits.softness > 0.55 { return "cool and gentle" }
        if traits.drama > 0.6 { return "dramatic" }
        if traits.energy < 0.35 { return "quiet" }
        if traits.warmth < -0.35 { return "cool" }
        if traits.warmth > 0.35 { return "warm" }
        return "balanced"
    }

    private func adjustmentSentence(_ adjustment: MoodAdjustment) -> String? {
        switch adjustment {
        case .none:
            return nil
        case .brighter:
            return "Brighter lifts the values so the same hues read in clearer light."
        case .softer:
            return "Softer quiets the chroma and eases every swatch toward a gentle mid tone."
        case .moreDramatic:
            return "More dramatic deepens the anchor, pushes the accent, and stretches the range from light to dark."
        }
    }

    private func quoted(_ prompt: String) -> String {
        let trimmed = prompt.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmed.count > 80 else { return "\"\(trimmed)\"" }
        let end = trimmed.index(trimmed.startIndex, offsetBy: 77)
        return "\"\(trimmed[..<end])...\""
    }
}
