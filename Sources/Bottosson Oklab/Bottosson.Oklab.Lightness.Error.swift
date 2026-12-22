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
        value.write(to: &text)
        text += " is out of valid range "
        Self.validRange.lowerBound.write(to: &text)
        text += "..."
        Self.validRange.upperBound.write(to: &text)
        return text
    }
}

extension Bottosson.Oklab.Lightness.Error: Swift.Equatable {}
extension Bottosson.Oklab.Lightness.Error: Swift.Hashable {}
