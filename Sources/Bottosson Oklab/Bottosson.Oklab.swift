extension Bottosson {
    /// A place in Oklab, Björn Ottosson's perceptual colour space ("A perceptual color space for image processing",
    /// bottosson.github.io, 2020): lightness `l` from 0 to 1, and the opponent axes `a` (green to red) and `b`
    /// (blue to yellow), unbounded. Oklab is relative to the D65 white.
    public struct Oklab: Sendable, Hashable {
        public var l: Double
        public var a: Double
        public var b: Double

        /// A place with its lightness clamped to 0 through 1; a NaN lightness becomes 0.
        public init(l: Double, a: Double, b: Double) {
            self.l = l.clamped(to: 0...1)
            self.a = a
            self.b = b
        }
    }
}

extension Bottosson.Oklab {
    public init(l: Lightness, a: Double, b: Double) {
        self.l = l.value
        self.a = a
        self.b = b
    }
}

extension Bottosson.Oklab {
    public static let black = Self(l: 0, a: 0, b: 0)

    public static let white = Self(l: 1, a: 0, b: 0)
}

extension Double {
    func clamped(to range: ClosedRange<Double>) -> Double {
        isNaN ? range.lowerBound : min(max(self, range.lowerBound), range.upperBound)
    }
}
