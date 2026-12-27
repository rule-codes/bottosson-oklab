import Bottosson_Oklab
import Testing

enum `Bottosson.Oklab Tests` {}

extension `Bottosson.Oklab Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `Bottosson.Oklab Tests`.Test.Unit {
    typealias Oklab = Bottosson.Oklab

    static let samples: [(Double, Double, Double)] = [
        (0, 0, 0), (1, 1, 1), (1, 0, 0), (0, 1, 0), (0, 0, 1),
        (0.2, 0.5, 0.8), (0.9, 0.1, 0.4), (0.018, 0.018, 0.018),
    ]

    @Test
    func `white is at L 1 and greys have no a or b`() {
        let white = Oklab.coordinates(red: 1.0, green: 1.0, blue: 1.0)
        #expect(abs(white.l - 1) < 1e-6 && abs(white.a) < 1e-6 && abs(white.b) < 1e-6)
        let grey = Oklab.coordinates(red: Float(0.18), green: 0.18, blue: 0.18)
        #expect(abs(grey.a) < 1e-5 && abs(grey.b) < 1e-5)
        #expect(Oklab.coordinates(red: 0.0, green: 0.0, blue: 0.0) == (l: 0, a: 0, b: 0))
    }

    @Test
    func `linear is the inverse of coordinates`() {
        for (r, g, b) in Self.samples {
            let place = Oklab.coordinates(red: r, green: g, blue: b)
            let back = Oklab.linear(l: place.l, a: place.a, b: place.b)
            #expect(abs(back.red - r) < 1e-6 && abs(back.green - g) < 1e-6 && abs(back.blue - b) < 1e-6)
        }
    }

    @Test
    func `Float is Double's arithmetic in single precision`() {
        for (r, g, b) in Self.samples {
            let single = Oklab.coordinates(red: Float(r), green: Float(g), blue: Float(b))
            let double = Oklab.coordinates(red: Double(Float(r)), green: Double(Float(g)), blue: Double(Float(b)))
            #expect(abs(Double(single.l) - double.l) < 1e-5)
            #expect(abs(Double(single.a) - double.a) < 1e-5)
            #expect(abs(Double(single.b) - double.b) < 1e-5)
        }
    }

    @Test
    func `lightness is clamped to 0 through 1 and NaN becomes 0`() {
        #expect(Oklab(l: 1.5, a: 0, b: 0).l == 1)
        #expect(Oklab(l: -0.5, a: 0, b: 0).l == 0)
        #expect(Oklab(l: .nan, a: 0, b: 0).l == 0)
        #expect(Oklab(l: 0.5, a: 3, b: -3).a == 3)
    }

    @Test
    func `Lightness throws outside 0 through 1`() throws {
        let lightness = try Oklab.Lightness(0.5)
        #expect(lightness.value == 0.5)
        #expect(Oklab.Lightness(clamping: 1.5).value == 1)
        #expect(throws: Oklab.Lightness.Error.self) {
            _ = try Oklab.Lightness(-0.1)
        }
    }

    @Test
    func `Lightness takes both ends of its range`() throws {
        #expect(try Oklab.Lightness(0).value == 0)
        #expect(try Oklab.Lightness(1).value == 1)
    }

    @Test
    func `a Lightness error states the value and the valid range`() {
        #expect {
            _ = try Oklab.Lightness(1.5)
        } throws: { error in
            String(describing: error) == "Oklab lightness 1.5 is out of valid range 0.0...1.0"
        }
    }

    @Test
    func `a Lightness gives the same color as its value`() throws {
        #expect(Oklab(l: try Oklab.Lightness(0.5), a: 0.1, b: -0.1) == Oklab(l: 0.5, a: 0.1, b: -0.1))
    }

    @Test
    func `Oklab to LCH`() {
        let lch = Oklab.LCH(Oklab(l: 0.5, a: 0.1, b: 0.1))
        #expect(abs(lch.l - 0.5) < 0.001)
        #expect(abs(lch.c - 0.1414) < 0.01)
        #expect(abs(lch.h - 45) < 0.1)
    }

    @Test
    func `LCH to Oklab`() {
        let oklab = Oklab(Oklab.LCH(l: 0.5, c: 0.2, h: 90))
        #expect(abs(oklab.l - 0.5) < 0.001)
        #expect(abs(oklab.a) < 0.001)
        #expect(abs(oklab.b - 0.2) < 0.001)
    }

    @Test
    func `LCH raises a negative chroma to 0 and wraps the hue`() {
        let lch = Oklab.LCH(l: 0.5, c: -1, h: -90)
        #expect(lch.c == 0)
        #expect(lch.h == 270)
        #expect(Oklab.LCH(Oklab(l: 0.5, a: 0, b: -0.1)).h == 270)
    }
}
