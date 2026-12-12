extension Bottosson.Oklab.Lightness {
    public struct Error: Swift::Error, Sendable, CustomStringConvertible {
        public let value: Double
    }
}

extension Bottosson.Oklab.Lightness.Error {
    public static let validRange: ClosedRange<Double> = 0...1

    public var description: String {
        "Oklab lightness \(value) is out of valid range \(Self.validRange.lowerBound)...\(Self.validRange.upperBound)"
    }
}
