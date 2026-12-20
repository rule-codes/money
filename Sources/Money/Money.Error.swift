public import ISO_4217

extension Money {

    public enum Error: Swift::Error, Sendable, Hashable {

        case nonfinite

        case mismatch(ISO.`4217`.Code, ISO.`4217`.Code)

        case inexact
    }
}
