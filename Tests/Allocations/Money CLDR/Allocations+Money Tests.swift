#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Decimal
    import IETF_BCP_47
    import ISO_4217
    import Money
    import Money_CLDR
    import Testing

    extension Allocations {
        // SAFETY: built once and never mutated; the tests only read it.
        nonisolated(unsafe) static let amount: Money? = {
            do { return try Money(amount: Decimal.Format128.text([UInt8]("1349.50".utf8)), currency: .eur) } catch { return nil }
        }()

        @Test
        func `Money.formatted(in:) shows an amount in a locale's pattern`() {
            Self.record("Money.formatted(in:)", expected: 77) {
                guard let amount = Self.amount else { return }
                Benchmark.consume(amount.formatted(in: .nl))
            }
        }
    }
#endif
