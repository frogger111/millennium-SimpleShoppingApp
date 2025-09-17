//
//  ProductService.swift
//  SimpleShoppingApp
//
//  Created by Tobiasz Parys on 17/09/2025.
//
import RxSwift

protocol ProductServiceProtocol {
    func fetchProducts() async throws -> [ProductItem]
}

final class ProductService: ProductServiceProtocol {
    private let repository: ProductRepositoryProtocol
    private let disposeBag = DisposeBag()

    init(repository: ProductRepositoryProtocol = ProductRepository()) {
        self.repository = repository
    }

    func fetchProducts() async throws -> [ProductItem] {
        try await withCheckedThrowingContinuation { continuation in
            repository
                .fetchProducts()
                .map { $0.map(ProductItem.init(dto:)) }
                .subscribe(
                    onSuccess: { products in
                        continuation.resume(returning: products)
                    },
                    onFailure: { error in
                        continuation.resume(throwing: error)
                    }
                )
                .disposed(by: disposeBag)
        }
    }
}
