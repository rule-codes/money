#if CLDR
    import Decimal
    import IETF_BCP_47
    import ISO_4217
    import Money
    import Money_CLDR
    import Testing

    enum `Money+CLDR Tests` {}

    extension `Money+CLDR Tests` {
        @Suite
        struct Test {

            func money(_ text: String, _ currency: ISO.`4217`.Code) throws -> Money {
                try Money(amount: Decimal.Format128.text([UInt8](text.utf8)), currency: currency)
            }

            @Test
            func `an amount shows in the locale's currency pattern in Dutch`() throws {
                #expect(try money("1234", .eur).formatted(in: .nl) == "€\u{A0}1.234")
                #expect(try money("1234.50", .eur).formatted(in: .nl) == "€\u{A0}1.234,50")
                #expect(try money("-1234.50", .eur).formatted(in: .nl) == "€\u{A0}-1.234,50")
                #expect(try money("1234.50", .usd).formatted(in: .nl) == "US$\u{A0}1.234,50")
            }

            @Test
            func `an amount shows in the locale's currency pattern in English`() throws {
                #expect(try money("1234", .eur).formatted(in: .en) == "€1,234")
                #expect(try money("1234.50", .eur).formatted(in: .en) == "€1,234.50")
                #expect(try money("1234.50", .usd).formatted(in: .en) == "$1,234.50")
            }

            @Test
            func `a currency without minor units shows no fraction`() throws {
                #expect(try money("1234", .jpy).formatted(in: .en) == "¥1,234")
            }

            @Test
            func `an amount shows as many decimals as its currency has minor units`() throws {
                #expect(try money("1234.5", .bhd).formatted(in: .en) == "BHD\u{A0}1,234.500")
                #expect(try money("1234.567", .eur).formatted(in: .en) == "€1,234.57")
                #expect(try money("0.01", .eur).formatted(in: .en) == "€0.01")
            }

            @Test
            func `the largest and the smallest amount show in the locale's pattern too`() throws {
                #expect(try money("-0", .eur).formatted(in: .en).contains("€"))
                #expect(try money("1E-6176", .eur).formatted(in: .en).contains("€"))
                #expect(try money("1E6111", .eur).formatted(in: .en).prefix(24) == "€1,000,000,000,000,000,0")
            }
        }
    }
#endif
