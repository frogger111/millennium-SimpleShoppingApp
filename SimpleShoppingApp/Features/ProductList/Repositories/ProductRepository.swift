//
//  ProductRepository.swift
//  SimpleShoppingApp
//
//  Created by Tobiasz Parys on 17/09/2025.
//
import Foundation
import RxSwift

protocol ProductRepositoryProtocol {
    func fetchProducts() -> Single<[ProductDto]>
}

final class ProductRepository: ProductRepositoryProtocol {
    func fetchProducts() -> Single<[ProductDto]> {
        return Single.create { single in
            // Force unwrap, just to create the data, never used in production code
            let products = [
                ProductDto(name: "Banana", price: Decimal(string: "1.10")!),
                ProductDto(name: "Apple", price: Decimal(string: "2.20")!),
                ProductDto(name: "Potato", price: Decimal(string: "3.30")!),
                ProductDto(name: "Eggs", price: Decimal(string: "4.40")!),
                ProductDto(name: "Carrot", price: Decimal(string: "5.50")!),
                ProductDto(name: "Tomato", price: Decimal(string: "6.60")!),
            ]

            single(.success(products))

            return Disposables.create()
        }
    }
}
