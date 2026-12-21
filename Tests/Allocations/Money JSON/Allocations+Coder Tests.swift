#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Money
    import Money_JSON
    import Testing

    extension Allocations {
        @Test
        func `Money.coder makes the JSON coder`() {
            Self.record("Money.coder", expected: 1) { Benchmark.consume(Money.coder) }
        }
    }
#endif
