import XCTest
@testable import Moodboard

final class MoodInterpreterTests: XCTestCase {
    private let interpreter = MoodInterpreter()

    func testCozyIsWarmAndRecognized() {
        let traits = interpreter.interpret("COZY!")
        XCTAssertEqual(traits.keywords, ["cozy"])
        XCTAssertGreaterThan(traits.warmth, 0.5)
        XCTAssertGreaterThan(traits.softness, 0.7)
        XCTAssertEqual(traits.subjectLabel, "amber")
        XCTAssertNil(traits.atmosphereHue)
        XCTAssertFalse(traits.usedFallbackHue)
    }

    func testRainyBookstoreKeepsBothFamilies() {
        let traits = interpreter.interpret("rainy afternoon at a tiny bookstore")
        XCTAssertEqual(traits.keywords, ["rainy", "afternoon", "tiny", "bookstore"])
        XCTAssertFalse(traits.keywords.contains("book"))
        XCTAssertFalse(traits.keywords.contains("rain"))
        XCTAssertEqual(traits.subjectLabel, "amber")
        XCTAssertEqual(traits.atmosphereLabel, "slate")
        XCTAssertGreaterThan(traits.warmth, -0.2)
        XCTAssertNotNil(traits.atmosphereHue)
        let distance = HueMath.distance(traits.subjectHue, traits.atmosphereHue ?? traits.subjectHue)
        XCTAssertGreaterThan(distance, 50)
    }

    func testUnknownPhraseUsesAStableFallbackHue() {
        let first = interpreter.interpret("zzzqqq")
        let second = interpreter.interpret("  zzzqqq ")
        XCTAssertTrue(first.keywords.isEmpty)
        XCTAssertTrue(first.usedFallbackHue)
        XCTAssertEqual(first.subjectHue, second.subjectHue)
        XCTAssertEqual(first.subjectLabel, "studio")
    }

    func testLongerCueWinsOverItsPrefix() {
        let traits = interpreter.interpret("candlelit library")
        XCTAssertTrue(traits.keywords.contains("candlelit"))
        XCTAssertFalse(traits.keywords.contains("candle"))
        XCTAssertTrue(traits.keywords.contains("library"))
    }
}
