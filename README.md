# money

Use this package when you need an amount of money: a finite IEEE 754 decimal amount in one ISO 4217 currency.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/money", branch: "main")`
- `.product(name: "Money", package: "money")`
- `.product(name: "Money CLDR", package: "money")`, which needs `traits: ["CLDR"]` on the `.package` line
- `.product(name: "Money JSON", package: "money")`, which needs `traits: ["JSON"]` on the `.package` line

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Money` (library)
- `Money CLDR` (library)
- `Money JSON` (library)

## Traits

- `CLDR`
- `JSON`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Money

- `Money` (struct)
- `Money.Error` (enum)
