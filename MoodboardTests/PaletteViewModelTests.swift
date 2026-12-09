import XCTest
@testable import Moodboard

@MainActor
final class PaletteViewModelTests: XCTestCase {
    func testEmptyMoodDoesNotGenerate() {
        let (model, clipboard) = makeModel()
        model.generatePalette()
        XCTAssertNil(model.palette)
        XCTAssertEqual(model.statusMessage, "Describe a mood, feeling, or small scene.")
        XCTAssertTrue(clipboard.copied.isEmpty)
    }

    func testWhitespaceIsEmptyAndTypingClearsTheStatus() {
        let (model, _) = makeModel(mood: "   ")
        model.generatePalette()
        XCTAssertNotNil(model.statusMessage)
        model.updateMood("calm")
        XCTAssertNil(model.statusMessage)
    }

    func testGenerateThenGenerateAgainVariesThePalette() {
        let (model, _) = makeModel(mood: "cozy")
        model.generatePalette()
        let first = model.palette?.colors.map(\.hex)
        model.generatePalette()
        XCTAssertEqual(model.palette?.colors.count, 5)
        XCTAssertNotEqual(model.palette?.colors.map(\.hex), first)
        XCTAssertTrue(model.explanation.contains("amber"))
    }

    func testSurpriseUsesTheProvidedPrompt() {
        let (model, _) = makeModel(surprises: ScriptedSurprises(["storm over a quiet harbor"]))
        model.surpriseMe()
        XCTAssertEqual(model.moodText, "storm over a quiet harbor")
        XCTAssertEqual(model.adjustment, .none)
        XCTAssertEqual(model.palette?.colors.count, 5)
        XCTAssertEqual(model.palette?.prompt, "storm over a quiet harbor")
    }

    func testAdjustmentRegeneratesAndTogglesOff() {
        let (model, _) = makeModel(mood: "sunset")
        model.generatePalette()
        let original = model.palette?.colors.map(\.hex)
        model.select(adjustment: .softer)
        XCTAssertEqual(model.adjustment, .softer)
        XCTAssertNotEqual(model.palette?.colors.map(\.hex), original)
        XCTAssertTrue(model.explanation.contains("Softer"))
        model.select(adjustment: .softer)
        XCTAssertEqual(model.adjustment, .none)
        XCTAssertEqual(model.palette?.colors.map(\.hex), original)
    }

    func testCopySwatchAndPalette() {
        let (model, clipboard) = makeModel(mood: "lavender")
        model.generatePalette()
        let color = model.palette!.colors[2]
        model.copy(color)
        XCTAssertEqual(clipboard.lastCopied, color.hex)
        XCTAssertEqual(model.copyConfirmation, "Copied \(color.hex)")
        let confirmation = model.confirmationID
        model.copyPalette()
        XCTAssertEqual(clipboard.lastCopied, model.palette?.clipboardText)
        XCTAssertEqual(model.copyConfirmation, "Copied palette")
        XCTAssertNotEqual(model.confirmationID, confirmation)
        XCTAssertTrue(clipboard.lastCopied?.contains(color.hex) == true)
        XCTAssertTrue(clipboard.lastCopied?.hasPrefix("Moodboard — lavender") == true)
        model.dismissConfirmation()
        XCTAssertNil(model.copyConfirmation)
    }

    func testCopyPaletteDoesNothingWithoutColors() {
        let (model, clipboard) = makeModel()
        model.copyPalette()
        XCTAssertTrue(clipboard.copied.isEmpty)
        XCTAssertNil(model.copyConfirmation)
    }

    private func makeModel(
        mood: String = "",
        surprises: any SurprisePromptProviding = ScriptedSurprises(["moody noir"])
    ) -> (PaletteViewModel, InMemoryClipboard) {
        let clipboard = InMemoryClipboard()
        let model = PaletteViewModel(
            generator: PaletteServices.makeGenerator(),
            clipboard: clipboard,
            surprises: surprises,
            moodText: mood
        )
        return (model, clipboard)
    }
}

final class ScriptedSurprises: SurprisePromptProviding {
    private let prompts: [String]
    private var index = 0

    init(_ prompts: [String]) {
        self.prompts = prompts
    }

    func nextPrompt() -> String {
        guard !prompts.isEmpty else { return "cozy" }
        let prompt = prompts[index % prompts.count]
        index += 1
        return prompt
    }
}
