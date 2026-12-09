import XCTest
@testable import Moodboard

final class PaletteGeneratorTests: XCTestCase {
    private let generator = PaletteServices.makeGenerator()

    func testCozyPaletteIsNamedWarmAndReadable() {
        let result = generate("cozy")
        assertPalette(result)
        XCTAssertEqual(result.palette.colors.map(\.role), SwatchRole.buildOrder)
        XCTAssertTrue(result.explanation.contains("warm and soft"))
        XCTAssertTrue(result.explanation.contains("amber"))
        XCTAssertFalse(result.explanation.contains("Brighter"))
    }

    func testRainyBookstoreExplainsBothFamilies() {
        let result = generate("rainy afternoon at a tiny bookstore")
        assertPalette(result)
        XCTAssertTrue(result.explanation.contains("amber"))
        XCTAssertTrue(result.explanation.contains("slate"))
        XCTAssertEqual(Set(result.palette.colors.map(\.name)).count, 5)
    }

    func testAdjustmentsAreDescribedAndDeterministic() {
        let brighter = generate("sunset", adjustment: .brighter)
        let again = generate("sunset", adjustment: .brighter)
        let base = generate("sunset")
        XCTAssertEqual(brighter, again)
        XCTAssertNotEqual(brighter.palette.colors.map(\.hex), base.palette.colors.map(\.hex))
        XCTAssertTrue(brighter.explanation.contains("Brighter"))
        XCTAssertTrue(generate("sunset", adjustment: .softer).explanation.contains("Softer"))
        XCTAssertTrue(generate("sunset", adjustment: .moreDramatic).explanation.contains("More dramatic"))
    }

    func testUnknownPromptStillReturnsFiveReadableColors() {
        let result = generate("zzzqqq glass harmonica")
        assertPalette(result)
        XCTAssertTrue(result.explanation.contains("does not match a known mood"))
    }

    func testCaseOnlyChangesTheStoredPrompt() {
        let lower = generate("cozy")
        let upper = generate("  Cozy ")
        XCTAssertEqual(lower.palette.colors.map(\.hex), upper.palette.colors.map(\.hex))
        XCTAssertEqual(lower.palette.colors.map(\.name), upper.palette.colors.map(\.name))
        XCTAssertEqual(upper.palette.prompt, "Cozy")
    }

    func testRepeatedVariationChangesThePalette() {
        let first = generate("harbor", variation: 0)
        let second = generate("harbor", variation: 1)
        XCTAssertNotEqual(first.palette.colors.map(\.hex), second.palette.colors.map(\.hex))
    }

    private func generate(
        _ prompt: String,
        adjustment: MoodAdjustment = .none,
        variation: Int = 0
    ) -> PaletteGeneration {
        generator.generate(
            PaletteRequest(prompt: prompt, adjustment: adjustment, variation: variation)
        )
    }

    private func assertPalette(_ result: PaletteGeneration) {
        XCTAssertEqual(result.palette.colors.count, 5)
        XCTAssertFalse(result.explanation.isEmpty)
        XCTAssertLessThan(result.explanation.split(separator: " ").count, 80)
        var names = Set<String>()
        var hexes = Set<String>()
        for color in result.palette.colors {
            XCTAssertFalse(color.name.isEmpty)
            XCTAssertTrue(names.insert(color.name).inserted, color.name)
            XCTAssertTrue(HexColor.isValidHex(color.hex))
            XCTAssertTrue(hexes.insert(color.hex).inserted, color.hex)
            XCTAssertGreaterThanOrEqual(contrast(color.textHex, on: color.hex), 4.5, color.hex)
        }
    }
}
