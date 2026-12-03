# bottosson-oklab

Use this package when you need Oklab, Björn Ottosson's perceptual colour space ("A perceptual color space for image processing", bottosson.github.io, 2020), or its polar form. Start from `Bottosson.Oklab`, or `Bottosson.Oklab.LCH` for lightness, chroma and hue. To work in linear light in `Float` or any other precision, use `Bottosson.Oklab.coordinates(red:green:blue:)` and `Bottosson.Oklab.linear(l:a:b:)`. To convert a colour from any other space to Oklab, use rule-codes/color.

## Laws

- Oklab is defined from linear sRGB under the D65 white, by Ottosson's two matrices with a cube root between them, to the digits his page prints.
- `coordinates(red:green:blue:)` and `linear(l:a:b:)` take and give linear sRGB in any `BinaryFloatingPoint`, unclamped, with the cube root worked in `Double` and rounded to the precision used. The cube root of a negative response is negative. `linear(l:a:b:)` is the inverse of `coordinates(red:green:blue:)` to the digits of the inverse matrices.
- `Bottosson.Oklab` clamps lightness to 0 through 1; a NaN lightness becomes 0. The `a` and `b` axes are not bounded. `Bottosson.Oklab.Lightness.init(_:)` throws outside that range instead.
- `Bottosson.Oklab.LCH` raises a negative chroma to 0 and wraps the hue into 0 up to 360 degrees. Its chroma is √(a² + b²) and its hue atan2(b, a) in degrees.
