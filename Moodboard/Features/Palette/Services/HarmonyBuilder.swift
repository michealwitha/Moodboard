import Foundation

protocol HarmonyBuilding {
    func build(traits: MoodTraits, adjustment: MoodAdjustment, variation: Int) -> [SwatchSpec]
}

struct HarmonyBuilder: HarmonyBuilding {
    func build(traits: MoodTraits, adjustment: MoodAdjustment, variation: Int) -> [SwatchSpec] {
        let offset = SeedDeriver.hueOffset(variation: variation)
        let tick = SeedDeriver.lightnessTick(variation: variation)
        let hues = roleHues(traits: traits, offset: offset)
        let saturationBase = baseSaturation(traits)
        let lightness = baseLightness(traits)
        let specs = SwatchRole.buildOrder.map { role -> SwatchSpec in
            let color = HSLColor(
                hue: hues[role] ?? traits.subjectHue,
                saturation: saturation(base: saturationBase, role: role),
                lightness: (lightness[role] ?? 0.5) + (role == .core ? tick : 0)
            )
            return SwatchSpec(role: role, color: apply(adjustment, to: color, role: role).clamped())
        }
        return uniquify(specs)
    }

    private func roleHues(traits: MoodTraits, offset: Double) -> [SwatchRole: Double] {
        let core = HueMath.normalize(traits.subjectHue + offset)
        let anchor = HueMath.normalize(core - 12)
        if let atmosphere = traits.atmosphereHue {
            let ground = HueMath.normalize(atmosphere + offset)
            let support = HueMath.normalize(HueMath.lerp(atmosphere, traits.subjectHue, t: 0.35) + offset)
            let accent = HueMath.normalize(core + 46)
            return [
                .ground: ground,
                .support: support,
                .core: core,
                .accent: accent,
                .anchor: anchor
            ]
        }
        return [
            .ground: HueMath.normalize(core + 8),
            .support: HueMath.normalize(core + 20),
            .core: core,
            .accent: HueMath.normalize(core + 34),
            .anchor: anchor
        ]
    }

    private func baseSaturation(_ traits: MoodTraits) -> Double {
        let energetic = 0.16 + traits.energy * 0.62
        let softened = energetic * (1 - traits.softness * 0.58)
        return HueMath.clamp(softened, 0.08, 0.9)
    }

    private func saturation(base: Double, role: SwatchRole) -> Double {
        switch role {
        case .ground:
            return HueMath.clamp(base * 0.42, 0.06, 0.55)
        case .support:
            return HueMath.clamp(base * 0.75, 0.08, 0.75)
        case .core:
            return HueMath.clamp(base, 0.10, 0.88)
        case .accent:
            return HueMath.clamp(base * 1.12, 0.14, 0.94)
        case .anchor:
            return HueMath.clamp(base * 0.72, 0.08, 0.80)
        }
    }

    private func baseLightness(_ traits: MoodTraits) -> [SwatchRole: Double] {
        let drama = traits.drama
        return [
            .ground: HueMath.clamp(0.90 - drama * 0.08, 0.72, 0.94),
            .support: HueMath.clamp(0.74 - drama * 0.08, 0.50, 0.86),
            .core: HueMath.clamp(0.56 - drama * 0.06, 0.36, 0.70),
            .accent: HueMath.clamp(0.48 + traits.energy * 0.04 - drama * 0.04, 0.32, 0.66),
            .anchor: HueMath.clamp(0.24 - drama * 0.08, 0.08, 0.36)
        ]
    }

    private func apply(_ adjustment: MoodAdjustment, to color: HSLColor, role: SwatchRole) -> HSLColor {
        var updated = color
        switch adjustment {
        case .none:
            break
        case .brighter:
            let lift = role == .anchor ? 0.06 : 0.11
            updated.lightness = min(0.94, updated.lightness + lift)
            updated.saturation = min(0.90, updated.saturation + 0.06)
        case .softer:
            updated.saturation *= 0.52
            updated.lightness = updated.lightness * 0.62 + 0.70 * 0.38
        case .moreDramatic:
            switch role {
            case .ground:
                updated.lightness = min(0.95, updated.lightness + 0.04)
                updated.saturation = max(0.05, updated.saturation * 0.75)
            case .support:
                updated.lightness = min(0.90, updated.lightness + 0.02)
            case .core:
                updated.saturation = min(0.95, updated.saturation + 0.12)
            case .accent:
                updated.saturation = min(0.98, updated.saturation + 0.22)
                updated.hue = HueMath.normalize(updated.hue + 18)
                updated.lightness = max(0.32, updated.lightness - 0.04)
            case .anchor:
                updated.lightness = max(0.06, updated.lightness - 0.10)
                updated.saturation = min(0.85, updated.saturation + 0.08)
            }
        }
        return updated
    }

    private func uniquify(_ specs: [SwatchSpec]) -> [SwatchSpec] {
        var used = Set<String>()
        return specs.map { spec in
            var color = spec.color
            var tries = 0
            while used.contains(color.hex), tries < 16 {
                color.lightness = HueMath.clamp(color.lightness - 0.04, 0.05, 0.96)
                color.hue = HueMath.normalize(color.hue + 7)
                color = color.clamped()
                tries += 1
            }
            used.insert(color.hex)
            return SwatchSpec(role: spec.role, color: color)
        }
    }
}
