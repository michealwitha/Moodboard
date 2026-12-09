import Darwin

struct RGBChannels: Equatable {
    var red: Double
    var green: Double
    var blue: Double
}

struct HSLColor: Equatable {
    var hue: Double
    var saturation: Double
    var lightness: Double

    func clamped() -> HSLColor {
        HSLColor(
            hue: HueMath.normalize(hue),
            saturation: HueMath.clamp(saturation, 0, 1),
            lightness: HueMath.clamp(lightness, 0, 1)
        )
    }

    var rgb: RGBChannels {
        let color = clamped()
        let hueUnit = color.hue / 360
        let saturation = color.saturation
        let lightness = color.lightness
        if saturation == 0 {
            return RGBChannels(red: lightness, green: lightness, blue: lightness)
        }
        let q = lightness < 0.5
            ? lightness * (1 + saturation)
            : lightness + saturation - lightness * saturation
        let p = 2 * lightness - q
        return RGBChannels(
            red: HueMath.hueToChannel(p, q, hueUnit + 1.0 / 3.0),
            green: HueMath.hueToChannel(p, q, hueUnit),
            blue: HueMath.hueToChannel(p, q, hueUnit - 1.0 / 3.0)
        )
    }

    var hex: String {
        HexColor.format(rgb)
    }

    var relativeLuminance: Double {
        HexColor.relativeLuminance(rgb)
    }

    var contrastingTextHex: String {
        let dark = "#1C1917"
        let light = "#FBF8F3"
        let background = relativeLuminance
        let darkContrast = HexColor.contrast(background, HexColor.relativeLuminance(hex: dark))
        let lightContrast = HexColor.contrast(background, HexColor.relativeLuminance(hex: light))
        return darkContrast >= lightContrast ? dark : light
    }
}

enum HueMath {
    static func normalize(_ hue: Double) -> Double {
        var value = hue.truncatingRemainder(dividingBy: 360)
        if value < 0 { value += 360 }
        return value
    }

    static func clamp(_ value: Double, _ lower: Double, _ upper: Double) -> Double {
        min(upper, max(lower, value))
    }

    static func distance(_ a: Double, _ b: Double) -> Double {
        let delta = abs(normalize(a) - normalize(b))
        return min(delta, 360 - delta)
    }

    static func lerp(_ a: Double, _ b: Double, t: Double) -> Double {
        var delta = normalize(b) - normalize(a)
        if delta > 180 { delta -= 360 }
        if delta < -180 { delta += 360 }
        return normalize(normalize(a) + delta * t)
    }

    static func hueToChannel(_ p: Double, _ q: Double, _ t0: Double) -> Double {
        var t = t0
        if t < 0 { t += 1 }
        if t > 1 { t -= 1 }
        if t < 1.0 / 6.0 { return p + (q - p) * 6 * t }
        if t < 1.0 / 2.0 { return q }
        if t < 2.0 / 3.0 { return p + (q - p) * (2.0 / 3.0 - t) * 6 }
        return p
    }

    static func hashHue(_ text: String) -> Double {
        var hash: UInt64 = 14_695_981_039_346_656_037
        for byte in text.utf8 {
            hash ^= UInt64(byte)
            hash &*= 1_099_511_628_211
        }
        return Double(hash % 360)
    }

    static func gamma(_ channel: Double) -> Double {
        if channel <= 0.04045 { return channel / 12.92 }
        return exp(2.4 * log((channel + 0.055) / 1.055))
    }
}

enum HexColor {
    static func format(_ rgb: RGBChannels) -> String {
        "#" + hexByte(rgb.red) + hexByte(rgb.green) + hexByte(rgb.blue)
    }

    private static func hexByte(_ channel: Double) -> String {
        let hex = String(channelByte(channel), radix: 16, uppercase: true)
        return hex.count == 1 ? "0" + hex : hex
    }

    static func channelByte(_ channel: Double) -> Int {
        Int((HueMath.clamp(channel, 0, 1) * 255).rounded())
    }

    static func parse(_ hex: String) -> RGBChannels? {
        let trimmed = hex.drop(while: \.isWhitespace)
        let rawSlice = trimmed.hasPrefix("#") ? trimmed.dropFirst() : trimmed
        let cleaned = rawSlice.reversed().drop(while: \.isWhitespace).reversed()

        guard cleaned.count == 6, let value = UInt32(String(cleaned), radix: 16) else {
            return nil
        }
        return RGBChannels(
            red: Double((value >> 16) & 0xFF) / 255,
            green: Double((value >> 8) & 0xFF) / 255,
            blue: Double(value & 0xFF) / 255
        )
    }

    static func relativeLuminance(_ rgb: RGBChannels) -> Double {
        0.2126 * HueMath.gamma(rgb.red)
            + 0.7152 * HueMath.gamma(rgb.green)
            + 0.0722 * HueMath.gamma(rgb.blue)
    }

    static func relativeLuminance(hex: String) -> Double {
        guard let rgb = parse(hex) else { return 0 }
        return relativeLuminance(rgb)
    }

    static func contrast(_ first: Double, _ second: Double) -> Double {
        let lighter = max(first, second)
        let darker = min(first, second)
        return (lighter + 0.05) / (darker + 0.05)
    }

    static func isValidHex(_ hex: String) -> Bool {
        guard hex.count == 7, hex.hasPrefix("#") else { return false }
        return hex.dropFirst().allSatisfy(\.isHexDigit)
    }
}

enum StudioHex {
    static let paper = "#F3EEE6"
    static let ink = "#1C1917"
    static let inkSoft = "#57534E"
    static let line = "#E3DAD0"
    static let card = "#FBF8F3"
    static let accent = "#7C2D12"
    static let chip = "#EFE7DC"
    static let onInk = "#FBF8F3"
}
