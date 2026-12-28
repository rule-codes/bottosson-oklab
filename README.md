# bottosson-oklab

Use this package when you need Oklab, Björn Ottosson's perceptual colour space ("A perceptual color space for image processing", bottosson.github.io, 2020), or its polar form.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/bottosson-oklab", branch: "main")`
- `.product(name: "Bottosson Oklab", package: "bottosson-oklab")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Bottosson Oklab` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Bottosson_Oklab

- `Bottosson.Oklab` (struct)
- `Bottosson.Oklab.LCH` (struct)
- `Bottosson.Oklab.Lightness` (struct)
- `Bottosson.Oklab.Lightness.Error` (struct)
