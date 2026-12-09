#if canImport(UIKit)
import UIKit

@MainActor
final class PasteboardColorCopying: ColorCopying {
    func copy(_ text: String) {
        UIPasteboard.general.string = text
    }
}
#endif
