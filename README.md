# ietf-rfc-5234

An independent implementation of IETF RFC 5234. Not affiliated with, endorsed by or certified by the IETF.

Use this package when you need to check whether some bytes match a grammar written in ABNF, the notation RFCs use for their syntax.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-5234", branch: "main")`
- `.product(name: "IETF RFC 5234", package: "ietf-rfc-5234")`
- `.product(name: "IETF RFC 5234 Case Sensitivity", package: "ietf-rfc-5234")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IETF RFC 5234` (library)
- `IETF RFC 5234 Case Sensitivity` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_5234

- `IETF.RFC.5234` (enum)
- `IETF.RFC.5234.CoreRules` (enum)
- `IETF.RFC.5234.Element` (enum)
- `IETF.RFC.5234.Rule` (struct)
- `IETF.RFC.5234.Terminal` (struct)
- `IETF.RFC.5234.Validator` (enum)
- `IETF.RFC.5234.Validator.Error` (enum)

### IETF_RFC_5234_Case_Sensitivity

- `IETF.RFC.7405` (enum)
