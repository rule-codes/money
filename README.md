# money

Use this package when you need an amount of money: a finite IEEE 754 decimal amount in one ISO 4217 currency. The `Money` product holds `Money`, built with `Money(amount:currency:)` from a `Decimal.Format128` of the package decimal and an ``ISO.`4217`.Code`` of the package iso-4217. It compares and adds amounts of one currency only. To turn an amount into text for a reader, use the words of the product that shows it; this package has no display formatting.

## Laws

- An amount is finite. `Money(amount:currency:)` throws `Money.Error.nonfinite` for a NaN or an infinity, so `==` is reflexive and `Money` is lawfully `Hashable`.
- `==` and `hash(into:)` compare the amount by numeric value and the currency by code. 1349.5 EUR equals 1349.50 EUR and they hash alike; −0 equals +0. The same amount in two currencies is unequal.
- `Money` is not `Comparable`. `compare(_:)` returns an `Order.Comparison` of the package order for two amounts of one currency, and throws `Money.Error.mismatch` with both codes for two currencies. It never compares EUR with USD.
- `adding(_:)` adds two amounts of one currency, and throws `Money.Error.mismatch` for two currencies. A sum is exact or it throws `Money.Error.inexact`: the addition uses `Decimal.Context.format128` (34 digits), and any raised status flag, rounding or overflow, rejects it. There is no other arithmetic.
- The amount's scale is not checked against the currency's minor units: 1349.505 EUR is a valid amount. Rounding to minor units is the caller's choice.
