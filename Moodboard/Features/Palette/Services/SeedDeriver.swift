import Foundation

enum SeedDeriver {
    static func hueOffset(variation: Int) -> Double {
        Double(positiveModulo(variation, 8)) * 2.5 - 7.5
    }

    static func lightnessTick(variation: Int) -> Double {
        Double(positiveModulo(variation, 5)) * 0.012
    }

    private static func positiveModulo(_ value: Int, _ divisor: Int) -> Int {
        let remainder = value % divisor
        return remainder >= 0 ? remainder : remainder + divisor
    }
}
