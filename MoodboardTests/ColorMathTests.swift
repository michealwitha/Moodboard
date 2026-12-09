import XCTest
@testable import Moodboard

final class ColorMathTests: XCTestCase {
    func testPrimaryHuesBecomePureHex() {
        XCTAssertEqual(HSLColor(hue: 0, saturation: 1, lightness: 0.5).hex, "#FF0000")
        XCTAssertEqual(HSLColor(hue: 120, saturation: 1, lightness: 0.5).hex, "#00FF00")
        XCTAssertEqual(HSLColor(hue: 240, saturation: 1, lightness: 0.5).hex, "#0000FF")
        XCTAssertEqual(HSLColor(hue: 0, saturation: 0, lightness: 1).hex, "#FFFFFF")
        XCTAssertEqual(HSLColor(hue: 0, saturation: 0, lightness: 0).hex, "#000000")
    }

    func testHexRoundTrip() {
        let original = "#7C2D12"
        let parsed = HexColor.parse(original)
        XCTAssertNotNil(parsed)
        XCTAssertEqual(HexColor.format(parsed!), original)
        XCTAssertTrue(HexColor.isValidHex(original))
        XCTAssertFalse(HexColor.isValidHex("7C2D12"))
        XCTAssertNil(HexColor.parse("#GG0000"))
    }

    func testHueWrapsAndDistanceTakesTheShortArc() {
        XCTAssertEqual(HueMath.normalize(360), 0)
        XCTAssertEqual(HueMath.normalize(-20), 340)
        XCTAssertEqual(HueMath.distance(10, 350), 20)
        XCTAssertEqual(HueMath.lerp(350, 10, t: 0.5), 0)
    }

    func testContrastingTextPrefersTheReadableInk() {
        let white = HSLColor(hue: 0, saturation: 0, lightness: 1)
        let black = HSLColor(hue: 0, saturation: 0, lightness: 0)
        XCTAssertEqual(white.contrastingTextHex, "#1C1917")
        XCTAssertEqual(black.contrastingTextHex, "#FBF8F3")
        XCTAssertGreaterThanOrEqual(contrast(white.contrastingTextHex, on: white.hex), 4.5)
        XCTAssertGreaterThanOrEqual(contrast(black.contrastingTextHex, on: black.hex), 4.5)
    }

    func testStudioChromeMeetsTextContrast() {
        let pairs = [
            (StudioHex.ink, StudioHex.paper),
            (StudioHex.ink, StudioHex.card),
            (StudioHex.ink, StudioHex.chip),
            (StudioHex.inkSoft, StudioHex.paper),
            (StudioHex.inkSoft, StudioHex.card),
            (StudioHex.onInk, StudioHex.ink),
            (StudioHex.accent, StudioHex.paper),
            (StudioHex.accent, StudioHex.card)
        ]
        for pair in pairs {
            let ratio = contrast(pair.0, on: pair.1)
            XCTAssertGreaterThanOrEqual(ratio, 4.5, "\(pair.0) on \(pair.1) is \(ratio)")
        }
    }

    func testSamePhraseHashesToAStableHue() {
        XCTAssertEqual(HueMath.hashHue("quiet glass"), HueMath.hashHue("quiet glass"))
        XCTAssertNotEqual(HueMath.hashHue("quiet glass"), HueMath.hashHue("loud glass"))
    }
}

func contrast(_ text: String, on background: String) -> Double {
    HexColor.contrast(
        HexColor.relativeLuminance(hex: text),
        HexColor.relativeLuminance(hex: background)
    )
}
