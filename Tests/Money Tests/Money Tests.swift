import Decimal
import ISO_4217
import Money
import Order
import Testing

enum `Money Tests` {}

extension `Money Tests` {
    @Suite
    struct Test {

        func amount(_ text: String) throws(Decimal.Error) -> Decimal.Format128 {
            try Decimal.Format128.text([UInt8](text.utf8))
        }

        @Test
        func `an integer of minor units is the currency's amount and back`() throws {
            let euros = try #require(Money(minorUnits: -1900, currency: .eur))
            #expect(euros == (try Money(amount: -19, currency: .eur)))
            #expect(euros.minorUnits == -1900)
            #expect(Money(minorUnits: 500, currency: .jpy)?.amount == 500)
        }

        @Test
        func `an amount finer than the minor unit has no integer`() throws {
            let price = try Money(amount: amount("0.005"), currency: .eur)
            #expect(price.minorUnits == nil)
        }

        @Test
        func `money holds its amount and currency`() throws {
            let price = try Money(amount: amount("1349.50"), currency: .eur)
            #expect(price.amount == (try amount("1349.50")))
            #expect(price.currency == .eur)
        }

        @Test
        func `amounts of one cohort are equal and hash alike`() throws {
            let a = try Money(amount: amount("1349.5"), currency: .eur)
            let b = try Money(amount: amount("1349.50"), currency: .eur)
            #expect(a == b)
            #expect(a.hashValue == b.hashValue)
        }

        @Test
        func `the same amount in another currency is not equal`() throws {
            let euros = try Money(amount: amount("1529"), currency: .eur)
            let dollars = try Money(amount: amount("1529"), currency: .usd)
            #expect(euros != dollars)
        }

        @Test
        func `a nonfinite amount is rejected`() throws {
            #expect(throws: Money.Error.nonfinite) {
                try Money(amount: .nan(), currency: .eur)
            }
            #expect(throws: Money.Error.nonfinite) {
                try Money(amount: .infinity(sign: .minus), currency: .eur)
            }
        }

        @Test
        func `amounts of one currency compare`() throws {
            let low = try Money(amount: amount("1349.50"), currency: .eur)
            let high = try Money(amount: amount("1529"), currency: .eur)
            #expect(try low.compare(high) == .less)
            #expect(try high.compare(low) == .greater)
            #expect(try low.compare(Money(amount: amount("1349.5"), currency: .eur)) == .equal)
        }

        @Test
        func `amounts of two currencies do not compare`() throws {
            let euros = try Money(amount: amount("1349.50"), currency: .eur)
            let dollars = try Money(amount: amount("1529"), currency: .usd)
            #expect(throws: Money.Error.mismatch(.eur, .usd)) {
                try euros.compare(dollars)
            }
        }

        @Test
        func `amounts of one currency add exactly`() throws {
            let a = try Money(amount: amount("1529"), currency: .eur)
            let b = try Money(amount: amount("1349.50"), currency: .eur)
            let sum = try a.adding(b)
            #expect(sum == (try Money(amount: amount("2878.50"), currency: .eur)))
        }

        @Test
        func `amounts of two currencies do not add`() throws {
            let euros = try Money(amount: amount("1529"), currency: .eur)
            let dollars = try Money(amount: amount("1349.50"), currency: .usd)
            #expect(throws: Money.Error.mismatch(.eur, .usd)) {
                try euros.adding(dollars)
            }
        }

        @Test
        func `a sum that rounds is rejected`() throws {
            let large = try Money(amount: amount("1E40"), currency: .eur)
            let cent = try Money(amount: amount("0.01"), currency: .eur)
            #expect(throws: Money.Error.inexact) {
                try large.adding(cent)
            }
        }

        @Test
        func `a currency without a minor unit has no integer of them`() throws {
            #expect(Money(minorUnits: 1, currency: .xau) == nil)
            #expect(try Money(amount: 1, currency: .xau).minorUnits == nil)
        }

        @Test
        func `every integer of minor units comes back`() throws {
            for value in [Int64.min, -1, 0, 1, Int64.max] {
                for currency in [ISO.`4217`.Code.eur, .jpy, .bhd, .clf] {
                    #expect(Money(minorUnits: value, currency: currency)?.minorUnits == value)
                }
            }
            #expect(try Money(amount: amount("1E30"), currency: .eur).minorUnits == nil)
        }
    }
}
