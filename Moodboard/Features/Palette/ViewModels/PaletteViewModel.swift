import Foundation
import Combine

@MainActor
final class PaletteViewModel: ObservableObject {
    @Published private(set) var moodText: String
    @Published private(set) var palette: Palette?
    @Published private(set) var explanation: String
    @Published private(set) var copyConfirmation: String?
    @Published private(set) var confirmationID: UUID
    @Published private(set) var statusMessage: String?
    @Published private(set) var adjustment: MoodAdjustment

    private let generator: any PaletteGenerating
    private let clipboard: any ColorCopying
    private let surprises: any SurprisePromptProviding
    private var variation: Int
    private var lastGeneratedPrompt: String?

    init(
        generator: any PaletteGenerating,
        clipboard: any ColorCopying,
        surprises: any SurprisePromptProviding,
        moodText: String = ""
    ) {
        self.generator = generator
        self.clipboard = clipboard
        self.surprises = surprises
        self.moodText = moodText
        self.palette = nil
        self.explanation = ""
        self.copyConfirmation = nil
        self.confirmationID = UUID()
        self.statusMessage = nil
        self.adjustment = .none
        self.variation = 0
        self.lastGeneratedPrompt = nil
    }

    func updateMood(_ text: String) {
        moodText = text
        if statusMessage != nil {
            statusMessage = nil
        }
    }

    func generatePalette() {
        let prompt = trimmedMood
        guard !prompt.isEmpty else {
            statusMessage = "Describe a mood, feeling, or small scene."
            return
        }
        statusMessage = nil
        let nextVariation = prompt == lastGeneratedPrompt ? variation + 1 : 0
        render(prompt: prompt, variation: nextVariation)
    }

    func surpriseMe() {
        moodText = surprises.nextPrompt()
        adjustment = .none
        statusMessage = nil
        lastGeneratedPrompt = nil
        variation = 0
        render(prompt: trimmedMood, variation: 0)
    }

    func select(adjustment newAdjustment: MoodAdjustment) {
        adjustment = adjustment == newAdjustment ? .none : newAdjustment
        guard palette != nil else { return }
        let prompt = trimmedMood.isEmpty ? (lastGeneratedPrompt ?? "") : trimmedMood
        guard !prompt.isEmpty else { return }
        render(prompt: prompt, variation: variation)
    }

    func copy(_ color: PaletteColor) {
        clipboard.copy(color.hex)
        confirm("Copied \(color.hex)")
    }

    func copyPalette() {
        guard let palette else { return }
        clipboard.copy(palette.clipboardText)
        confirm("Copied palette")
    }

    func dismissConfirmation() {
        copyConfirmation = nil
    }

    private var trimmedMood: String {
        moodText.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private func render(prompt: String, variation: Int) {
        let result = generator.generate(
            PaletteRequest(prompt: prompt, adjustment: adjustment, variation: variation)
        )
        palette = result.palette
        explanation = result.explanation
        lastGeneratedPrompt = prompt
        self.variation = variation
    }

    private func confirm(_ message: String) {
        copyConfirmation = message
        confirmationID = UUID()
    }
}
