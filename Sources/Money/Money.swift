public import Decimal
public import ISO_4217
public import Order

public struct Money: Sendable, Hashable {

    public let amount: Decimal.Format128

    public let currency: ISO.`4217`.Code

    public init(amount: Decimal.Format128, currency: ISO.`4217`.Code) throws(Money.Error) {
        guard amount.test.finite else {
            throw .nonfinite
        }
        self.amount = amount
        self.currency = currency
    }
}

extension Money {

    public func compare(_ other: Money) throws(Money.Error) -> Order.Comparison {
        guard currency == other.currency else {
            throw .mismatch(currency, other.currency)
        }
        return Order.Comparison(amount, other.amount)
    }

    public func adding(_ other: Money) throws(Money.Error) -> Money {
        guard currency == other.currency else {
            throw .mismatch(currency, other.currency)
        }
        let outcome = amount.operation.add(other.amount)
        guard outcome.status.isEmpty else {
            throw .inexact
        }
        return try Money(amount: outcome.value, currency: currency)
    }
}
