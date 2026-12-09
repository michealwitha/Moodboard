import Foundation

protocol PaletteGenerating {
    func generate(_ request: PaletteRequest) -> PaletteGeneration
}

struct PaletteGenerator: PaletteGenerating {
    var interpreter: any MoodInterpreting
    var harmony: any HarmonyBuilding
    var namer: any ColorNaming
    var explanations: any ExplanationComposing

    func generate(_ request: PaletteRequest) -> PaletteGeneration {
        let prompt = request.prompt.trimmingCharacters(in: .whitespacesAndNewlines)
        let traits = interpreter.interpret(prompt)
        let specs = harmony.build(
            traits: traits,
            adjustment: request.adjustment,
            variation: request.variation
        )
        precondition(specs.count == 5, "A palette has five swatches.")
        let names = namer.names(for: specs, traits: traits)
        let colors = zip(specs, names).map { spec, name in
            PaletteColor(
                name: name,
                hex: spec.color.hex,
                textHex: spec.color.contrastingTextHex,
                role: spec.role
            )
        }
        let palette = Palette(
            colors: colors,
            prompt: prompt,
            adjustment: request.adjustment,
            variation: request.variation
        )
        let explanation = explanations.explain(
            prompt: prompt,
            traits: traits,
            adjustment: request.adjustment
        )
        return PaletteGeneration(palette: palette, explanation: explanation)
    }
}

enum PaletteServices {
    static func makeGenerator() -> PaletteGenerator {
        PaletteGenerator(
            interpreter: MoodInterpreter(),
            harmony: HarmonyBuilder(),
            namer: ColorNamer(),
            explanations: ExplanationComposer()
        )
    }
}
