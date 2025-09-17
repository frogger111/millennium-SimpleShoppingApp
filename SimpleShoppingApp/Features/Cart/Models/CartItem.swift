//
//  CartItem.swift
//  SimpleShoppingApp
//
//  Created by Tobiasz Parys on 17/09/2025.
//

import Foundation

struct CartItem: Identifiable, Equatable {
    let id: UUID
    let name: String
    let unitPrice: Decimal
    var quantity: Int
    var convertedPrice: Decimal = 0
    var currencyCode: String

    var totalPrice: Decimal {
        unitPrice * Decimal(quantity)
    }
}
