import Foundation

enum SwatchRole: String, Equatable, CaseIterable, Identifiable {
    case ground
    case support
    case core
    case accent
    case anchor

    var id: String { rawValue }

    static let buildOrder: [SwatchRole] = [.ground, .support, .core, .accent, .anchor]

    var spokenName: String {
        switch self {
        case .ground: return "ground"
        case .support: return "support"
        case .core: return "core"
        case .accent: return "accent"
        case .anchor: return "anchor"
        }
    }
}
