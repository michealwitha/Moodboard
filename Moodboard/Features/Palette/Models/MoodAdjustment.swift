import Foundation

enum MoodAdjustment: String, Equatable, CaseIterable, Identifiable {
    case none
    case brighter
    case softer
    case moreDramatic

    var id: String { rawValue }

    static let controls: [MoodAdjustment] = [.brighter, .softer, .moreDramatic]
}
