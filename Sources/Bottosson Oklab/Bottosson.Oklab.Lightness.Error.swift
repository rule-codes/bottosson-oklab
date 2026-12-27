extension Bottosson.Oklab.Lightness {
    public struct Error: Swift::Error, CustomStringConvertible {
        public let value: Double
    }
}

extension Bottosson.Oklab.Lightness.Error {
    public static let validRange: ClosedRange<Double> = 0...1

    public var description: String {
        var text = "Oklab lightness "
        text.reserveCapacity(64)
        Self.write(value, to: &text)
        text += " is out of valid range "
        Self.write(Self.validRange.lowerBound, to: &text)
        text += "..."
        Self.write(Self.validRange.upperBound, to: &text)
        return text
    }

    private static func write(_ number: Double, to text: inout String) {
        number.write(to: &text)
    }
}

extension Bottosson.Oklab.Lightness.Error: Swift.Equatable {}
extension Bottosson.Oklab.Lightness.Error: Swift.Hashable {}
