//
//  ProductItem.swift
//  SimpleShoppingApp
//
//  Created by Tobiasz Parys on 17/09/2025.
//
import Foundation
import SSFoundation

struct ProductItem: Identifiable {
    let id = UUID()
    let name: String
    let price: Decimal
    let formattedPrice: String
}

extension ProductItem {
    init(dto: ProductDto) {
        self.name = dto.name
        self.price = dto.price
        self.formattedPrice = dto.price.formattedCurrency(code: Constants.Currency.baseCode)
    }
}
