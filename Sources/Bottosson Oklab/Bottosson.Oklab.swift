extension Bottosson {
    public struct Oklab: Sendable, Hashable {
        public var l: Double
        public var a: Double
        public var b: Double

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
