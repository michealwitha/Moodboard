import XCTest
@testable import Moodboard

final class HarmonyBuilderTests: XCTestCase {
    private let builder = HarmonyBuilder()
    private let interpreter = MoodInterpreter()

    func testBuildsFiveDistinctRoles() {
        let specs = build("cozy")
        XCTAssertEqual(specs.map(\.role), SwatchRole.buildOrder)
        XCTAssertEqual(Set(specs.map(\.color.hex)).count, 5)
    }

    func testVariationShiftsTheCoreHue() {
        let first = build("cozy", variation: 0).first { $0.role == .core }!
        let second = build("cozy", variation: 1).first { $0.role == .core }!
        XCTAssertEqual(second.color.hue, HueMath.normalize(first.color.hue + 2.5), accuracy: 0.001)
    }

    func testBrighterRaisesLightness() {
        let base = build("cozy")
        let brighter = build("cozy", adjustment: .brighter)
        XCTAssertGreaterThan(average(\.lightness, brighter), average(\.lightness, base) + 0.04)
    }

    func testSofterLowersSaturation() {
        let base = build("cozy")
        let softer = build("cozy", adjustment: .softer)
        XCTAssertLessThan(average(\.saturation, softer), average(\.saturation, base) * 0.7)
    }

    func testMoreDramaticStretchesTheValueRange() {
        let base = build("cozy")
        let dramatic = build("cozy", adjustment: .moreDramatic)
        XCTAssertGreaterThan(range(dramatic), range(base) + 0.08)
    }

    func testSameInputsAreDeterministic() {
        XCTAssertEqual(build("forest at dusk", variation: 2), build("forest at dusk", variation: 2))
    }

    private func build(
        _ prompt: String,
        adjustment: MoodAdjustment = .none,
        variation: Int = 0
    ) -> [SwatchSpec] {
        builder.build(
            traits: interpreter.interpret(prompt),
            adjustment: adjustment,
            variation: variation
        )
    }

    private func average(_ keyPath: KeyPath<HSLColor, Double>, _ specs: [SwatchSpec]) -> Double {
        specs.map { $0.color[keyPath: keyPath] }.reduce(0, +) / Double(specs.count)
    }

    private func range(_ specs: [SwatchSpec]) -> Double {
        let values = specs.map(\.color.lightness)
        return (values.max() ?? 0) - (values.min() ?? 0)
    }
}
