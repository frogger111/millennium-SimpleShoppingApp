//
//  DecimalFormatter+Extensions.swift
//  SSFoundation
//
//  Created by Tobiasz Parys on 17/09/2025.
//

import Foundation

extension Decimal {
    private static let formatter: NumberFormatter = {
        let f = NumberFormatter()
        f.numberStyle = .currency

        return f
    }()

    public func formattedCurrency(
        code: String,
        locale: Locale = Locale(identifier: "en_US")
    ) -> String {
        Self.formatter.currencyCode = code
        Self.formatter.locale = locale
        Self.formatter.numberStyle = .decimal
        Self.formatter.minimumFractionDigits = 2
        Self.formatter.maximumFractionDigits = 2
        return Self.formatter.string(from: self as NSDecimalNumber) ?? "-"
    }
}
