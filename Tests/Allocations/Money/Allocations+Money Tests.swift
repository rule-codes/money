#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Decimal
    import ISO_4217
    import Money
    import Testing

    extension Allocations {
        // SAFETY: built once and never mutated; the tests only read it.
        nonisolated(unsafe) static let price: Money? = {
            do { return try Money(amount: Decimal.Format128.text([UInt8]("1349.50".utf8)), currency: .eur) } catch { return nil }
        }()

        @Test
        func `Money.adding(_:) adds two amounts`() {
            Self.record("Money.adding(_:)", expected: 0) {
                guard let price = Self.price else { return }
                do { Benchmark.consume(try price.adding(price)) } catch {}
            }
        }

        @Test
        func `Money.minorUnits reads the integer of minor units`() {
            Self.record("Money.minorUnits", expected: 0) {
                guard let price = Self.price else { return }
                Benchmark.consume(price.minorUnits)
            }
        }

        @Test
        func `Money.compare(_:) compares two amounts`() {
            Self.record("Money.compare(_:)", expected: 0) {
                guard let price = Self.price else { return }
                do { Benchmark.consume(try price.compare(price)) } catch {}
            }
        }
    }
#endif
