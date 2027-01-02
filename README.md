# whatwg-infra

An independent implementation of WHATWG Infra. Not affiliated with, endorsed by or certified by the WHATWG.

The WHATWG Infra Standard: the terms and algorithms the other WHATWG standards stand on.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

Only this package's own tests cover it: no public test program and no public test data does.

## Install

- `.package(url: "https://github.com/rule-codes/whatwg-infra", branch: "main")`
- `.product(name: "WHATWG Infra", package: "whatwg-infra")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `WHATWG Infra` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### WHATWG_Infra

- `WHATWG.Infra` (enum)
- `WHATWG.Infra.ForgivingBase64` (enum)
- `WHATWG.Infra.Whitespace` (enum)

## Notice

The notices of third-party material are in [NOTICE.md](NOTICE.md).
