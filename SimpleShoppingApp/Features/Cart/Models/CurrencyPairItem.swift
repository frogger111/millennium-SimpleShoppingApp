//
//  CurrencyPairItem.swift
//  SimpleShoppingApp
//
//  Created by Tobiasz Parys on 17/09/2025.
//
import Foundation

struct CurrencyPairItem: Identifiable {
    let id = UUID()
    let currencyPair: CurrencyPair
    let name: String
}

extension CurrencyPairItem {
    init(currencyPair: CurrencyPair) {
        self.name = currencyPair.rawValue.replacingOccurrences(
            of: Constants.Currency.baseCode,
            with: ""
        )
        self.currencyPair = currencyPair
    }
}
