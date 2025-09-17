//
//  ProductDto.swift
//  SimpleShoppingApp
//
//  Created by Tobiasz Parys on 17/09/2025.
//
import Foundation

struct ProductDto: Decodable {
    let name: String
    let price: Decimal
}
