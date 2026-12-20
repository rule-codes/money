#if JSON
    public import Coder
    import Decimal
    public import ISO_4217
    public import JSON
    public import JSON_ISO_4217
    public import Money

    extension Money: JSON.Coded {

        @usableFromInline
        internal static func validated(
            _ fields: consuming (Swift::String, ISO.`4217`.Code)
        ) throws(JSON.Error) -> Money {
            let (text, currency) = fields
            guard currency.entry != nil else {
                throw .typeMismatch(expected: "ISO 4217 currency code", got: "\"\(currency.value)\" (unknown)")
            }
            let amount: Decimal.Format128
            do throws(Decimal.Error) {
                amount = try Decimal.Format128.text(text.utf8.span)
            } catch {
                throw .typeMismatch(expected: "decimal amount", got: "\"\(text)\" (\(error))")
            }
            do throws(Money.Error) {
                return try Money(amount: amount, currency: currency)
            } catch {
                throw .typeMismatch(expected: "finite decimal amount", got: "\"\(text)\" (\(error))")
            }
        }

        @usableFromInline
        internal static func fields(
            _ money: borrowing Money
        ) throws(JSON.Error) -> (Swift::String, ISO.`4217`.Code) {
            var bytes: [UInt8] = []
            money.amount.text.render(appending: &bytes, notation: .plain)
            return (Swift::String(decoding: bytes, as: UTF8.self), money.currency)
        }

        @inlinable
        public static var coder:
            Map<
                (Swift::String, ISO.`4217`.Code), Money, JSON.Error
            >.Coder<
                JSON.Object<JSON.String, Map<Swift::String, ISO.`4217`.Code, JSON.Error>.Coder<JSON.String>>
            >
        {
            let amount: JSON.Member<JSON.String> = JSON.Member("amount", JSON.String())
            let currency: JSON.Member<Map<Swift::String, ISO.`4217`.Code, JSON.Error>.Coder<JSON.String>> =
                JSON.Member("currency", ISO.`4217`.Code.coder)
            let object: JSON.Object<JSON.String, Map<Swift::String, ISO.`4217`.Code, JSON.Error>.Coder<JSON.String>> =
                JSON.Object(amount, currency)
            return Map.Coder(upstream: object, forward: validated, backward: fields)
        }
    }
#endif
