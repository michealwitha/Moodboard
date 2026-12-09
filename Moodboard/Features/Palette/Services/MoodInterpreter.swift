import Foundation

protocol MoodInterpreting {
    func interpret(_ prompt: String) -> MoodTraits
}

struct MoodInterpreter: MoodInterpreting {
    func interpret(_ prompt: String) -> MoodTraits {
        let normalized = Self.normalize(prompt)
        let matches = Self.matches(in: normalized)
        guard !matches.isEmpty else {
            return Self.fallback(for: normalized)
        }

        let weight = matches.reduce(0) { $0 + $1.cue.weight }
        let warmth = matches.reduce(0) { $0 + $1.cue.warmth * $1.cue.weight } / weight
        let energy = matches.reduce(0) { $0 + $1.cue.energy * $1.cue.weight } / weight
        let softness = matches.reduce(0) { $0 + $1.cue.softness * $1.cue.weight } / weight
        let drama = matches.reduce(0) { $0 + $1.cue.drama * $1.cue.weight } / weight
        let hueHits = matches.compactMap { match -> HueHit? in
            guard let hue = match.cue.hue else { return nil }
            return HueHit(hue: hue, weight: match.cue.weight, label: match.cue.label, position: match.position)
        }
        let subject = Self.subject(from: hueHits)
        let atmosphere = subject.flatMap { subject in
            hueHits
                .filter { $0.position != subject.position && HueMath.distance($0.hue, subject.hue) > 50 }
                .max { $0.weight < $1.weight }
        }
        let keywords = Self.unique(matches.sorted { $0.position < $1.position }.map { $0.cue.phrase })
        let nameWords = Self.unique(matches.sorted { $0.position < $1.position }.flatMap { $0.cue.words })

        return MoodTraits(
            warmth: HueMath.clamp(warmth, -1, 1),
            energy: HueMath.clamp(energy, 0, 1),
            softness: HueMath.clamp(softness, 0, 1),
            drama: HueMath.clamp(drama, 0, 1),
            subjectHue: subject?.hue ?? HueMath.hashHue(normalized),
            subjectLabel: subject?.label ?? "studio",
            subjectFromCue: subject != nil,
            atmosphereHue: atmosphere?.hue,
            atmosphereLabel: atmosphere?.label,
            keywords: keywords,
            nameWords: nameWords,
            usedFallbackHue: subject == nil
        )
    }

    private static func subject(from hueHits: [HueHit]) -> HueHit? {
        let strong = hueHits.filter { $0.weight >= 0.8 }
        return strong.max { $0.position < $1.position } ?? hueHits.max { $0.position < $1.position }
    }

    private static func fallback(for normalized: String) -> MoodTraits {
        let source = normalized.isEmpty ? "moodboard" : normalized
        return MoodTraits(
            warmth: 0,
            energy: 0.42,
            softness: 0.4,
            drama: 0.2,
            subjectHue: HueMath.hashHue(source),
            subjectLabel: "studio",
            subjectFromCue: false,
            atmosphereHue: nil,
            atmosphereLabel: nil,
            keywords: [],
            nameWords: [],
            usedFallbackHue: true
        )
    }

    static func normalize(_ prompt: String) -> String {
        let lowered = prompt.lowercased()
        let spaced = lowered.map { character -> Character in
            if character.isLetter || character.isNumber { return character }
            return " "
        }
        return String(spaced).split { $0.isWhitespace }.joined(separator: " ")
    }

    private static func matches(in normalized: String) -> [(cue: MoodCue, position: Int)] {
        guard !normalized.isEmpty else { return [] }
        let padded = " \(normalized) "
        let cues = MoodLexicon.cues.sorted { lhs, rhs in
            if lhs.phrase.count != rhs.phrase.count { return lhs.phrase.count > rhs.phrase.count }
            return lhs.phrase < rhs.phrase
        }
        var consumed: [Range<Int>] = []
        var matches: [(cue: MoodCue, position: Int)] = []
        for cue in cues {
            let needle = " \(cue.phrase) "
            var search = padded.startIndex
            while let found = padded.range(of: needle, range: search..<padded.endIndex) {
                let wordStart = padded.index(after: found.lowerBound)
                let wordEnd = padded.index(before: found.upperBound)
                let start = padded.distance(from: padded.startIndex, to: wordStart)
                let end = padded.distance(from: padded.startIndex, to: wordEnd)
                let span = start..<end
                if consumed.contains(where: { $0.overlaps(span) }) {
                    search = found.upperBound
                    continue
                }
                consumed.append(span)
                matches.append((cue, start))
                break
            }
        }
        return matches
    }

    private static func unique(_ words: [String]) -> [String] {
        var seen = Set<String>()
        var result: [String] = []
        for word in words where seen.insert(word).inserted {
            result.append(word)
        }
        return result
    }
}
