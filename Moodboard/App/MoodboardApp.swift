import SwiftUI

@main
struct MoodboardApp: App {
    private let viewModel = AppDependencies.live()

    var body: some Scene {
        WindowGroup {
            PaletteStudioView(viewModel: viewModel)
        }
    }
}
