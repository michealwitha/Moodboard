import Foundation

@MainActor
protocol ColorCopying: AnyObject {
    func copy(_ text: String)
}

@MainActor
final class InMemoryClipboard: ColorCopying {
    private(set) var copied: [String] = []

    var lastCopied: String? { copied.last }

    func copy(_ text: String) {
        copied.append(text)
    }
}
