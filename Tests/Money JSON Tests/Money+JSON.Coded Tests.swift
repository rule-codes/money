#if JSON
    import Decimal
    import ISO_4217
    import JSON
    import Money
    import Money_JSON
    import Testing

    enum `Money+JSON.Coded Tests` {}

    extension `Money+JSON.Coded Tests` {
        @Suite
        struct Test {
            @Test
            func `money is written as a decimal string and a code and read back`() throws {
                let price = try Money(
                    amount: Decimal.Format128.text([UInt8]("1349.50".utf8)),
                    currency: .eur
                )
                var bytes: [UInt8] = []
                try Money.coder.serialize(price, into: &bytes)
                #expect(String(decoding: bytes, as: UTF8.self) == #"{"amount":"1349.50","currency":"EUR"}"#)
                let read = try Money(jsonString: #"{"amount":"1349.50","currency":"EUR"}"#)
                #expect(read == price)
                var again: [UInt8] = []
                try Money.coder.serialize(read, into: &again)
                #expect(again == bytes)
            }

            @Test
            func `an unknown currency is refused`() {
                #expect(throws: JSON.Error.self) {
                    try Money(jsonString: #"{"amount":"1529","currency":"XYZ"}"#)
                }
            }

            @Test
            func `an amount that is not a finite decimal is refused`() {
                #expect(throws: JSON.Error.self) {
                    try Money(jsonString: #"{"amount":"NaN","currency":"EUR"}"#)
                }
                #expect(throws: JSON.Error.self) {
                    try Money(jsonString: #"{"amount":"12,50","currency":"EUR"}"#)
                }
            }
        }
    }
#endif
