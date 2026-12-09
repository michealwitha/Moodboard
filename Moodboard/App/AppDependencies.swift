import Foundation

@MainActor
enum AppDependencies {
    static func live() -> PaletteViewModel {
        PaletteViewModel(
            generator: PaletteServices.makeGenerator(),
            clipboard: makeClipboard(),
            surprises: SurprisePromptProvider()
        )
    }

    static func preview() -> PaletteViewModel {
        PaletteViewModel(
            generator: PaletteServices.makeGenerator(),
            clipboard: InMemoryClipboard(),
            surprises: SurprisePromptProvider()
        )
    }

    private static func makeClipboard() -> any ColorCopying {
        #if canImport(UIKit)
        PasteboardColorCopying()
        #else
        InMemoryClipboard()
        #endif
    }
}
