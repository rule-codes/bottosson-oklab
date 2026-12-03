import ISO_9899_Core

extension Bottosson.Oklab {
    /// A place in Oklab in polar form, as Ottosson gives it: lightness `l`, chroma `c` and hue `h` in degrees.
    public struct LCH: Sendable, Hashable {
        public var l: Double
        public var c: Double
        public var h: Double

        /// A place with lightness clamped to 0 through 1, a negative chroma raised to 0 and the hue wrapped into 0
        /// up to 360 degrees.
        public init(l: Double, c: Double, h: Double) {
            self.l = l.clamped(to: 0...1)
            self.c = max(0, c)
            self.h = h.truncatingRemainder(dividingBy: 360)
            if self.h < 0 { self.h += 360 }
        }
    }
}

extension Bottosson.Oklab.LCH {
    public static let black = Self(l: 0, c: 0, h: 0)

    public static let white = Self(l: 1, c: 0, h: 0)
}

extension Bottosson.Oklab.LCH {
    /// The polar form of a place: c = √(a² + b²), h = atan2(b, a) in degrees.
    public init(_ oklab: Bottosson.Oklab) {
        let c = ISO.`9899`.Math.sqrt(oklab.a * oklab.a + oklab.b * oklab.b)
        let h = ISO.`9899`.Math.atan2(oklab.b, oklab.a) * 180.0 / Double.pi
        self.init(l: oklab.l, c: c, h: h)
    }
}

extension Bottosson.Oklab {
    /// The Cartesian form of a polar place: a = c cos h, b = c sin h.
    public init(_ lch: LCH) {
        let radians = lch.h * Double.pi / 180.0
        self.init(l: lch.l, a: lch.c * ISO.`9899`.Math.cos(radians), b: lch.c * ISO.`9899`.Math.sin(radians))
    }
}
