//
//  Decimal+Extensions.swift
//  SimpleShoppingApp
//
//  Created by Tobiasz Parys on 17/09/2025.
//

import Foundation

extension Decimal {
    func rounded(scale: Int, mode: NSDecimalNumber.RoundingMode = .plain)
        -> Decimal
    {
        var result = Decimal()
        var original = self
        NSDecimalRound(&result, &original, scale, mode)
        return result
    }
}
