#if CLDR
    import Cardinal
    import Decimal
    public import IETF_BCP_47
    public import Money
    import Unicode_CLDR

    extension Money {

        public func formatted(in tag: IETF.BCP.`47`.Tag) -> String {
            var bytes: [UInt8] = []
            amount.text.render(appending: &bytes, notation: .plain)
            let text = Swift::String(decoding: bytes, as: UTF8.self)
            let value: Unicode.CLDR.Number.Decimal
            do throws(Unicode.CLDR.Number.Decimal.Error) {
                value = try Unicode.CLDR.Number.Decimal(text)
            } catch {
                return text + " " + currency.value
            }
            var format = Unicode.CLDR.Number.Format.currency
            if let units = currency.entry?.minorUnits.flatMap(UInt.init(exactly:)) {
                format.minimumFractionDigits = Cardinal(units)
                format.maximumFractionDigits = Cardinal(units)
                format.trailingZeros = .stripIfInteger
            }
            return value.formatted(currency: currency, format, in: tag)
        }
    }
#endif
