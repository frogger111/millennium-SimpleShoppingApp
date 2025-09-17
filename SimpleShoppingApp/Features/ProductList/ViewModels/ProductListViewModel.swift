//
//  ProductListViewModel.swift
//  SimpleShoppingApp
//
//  Created by Tobiasz Parys on 17/09/2025.
//
import Foundation
import RxSwift
import SwiftUI

@MainActor
protocol ProductListViewModelProtocol: ObservableObject {
    var products: [ProductItem]? { get }
    var error: Error? { get }
    var isLoading: Bool { get }
    var cartItemCount: Int { get }
    var cartViewModel: CartViewModel? { get set }
    var checkoutViewModel: CheckoutViewModel? { get set }

    func load()
    func retry()
    func productTapped(_ product: ProductItem)
    func cartTapped()
    func checkoutTapped()
}

final class ProductListViewModel: ProductListViewModelProtocol {
    @Published
    private(set) var products: [ProductItem]?

    @Published
    private(set) var error: Error?

    @Published
    private(set) var isLoading = false

    @Published
    private(set) var cartItemCount = 0

    @Published
    var cartViewModel: CartViewModel?

    @Published
    var checkoutViewModel: CheckoutViewModel?

    private let productService: ProductServiceProtocol
    private let cart: any CartProtocol
    private let disposeBag = DisposeBag()

    init(
        cart: any CartProtocol,
        productService: ProductServiceProtocol = ProductService()
    ) {
        self.cart = cart
        self.productService = productService
        bind()
    }

    func load() {
        if isLoading {
            return
        }

        isLoading = true
        error = nil
        Task {
            defer {
                isLoading = false
            }

            do {
                self.products = try await productService.fetchProducts()
            } catch {
                self.error = error
            }
        }
    }

    func retry() {
        load()
    }

    func productTapped(_ product: ProductItem) {
        cart.addItem(
            id: product.id,
            name: product.name,
            unitPrice: product.price,
            quantity: 1
        )
    }

    func cartTapped() {
        cartViewModel = CartViewModel(cart: cart)
    }

    func checkoutTapped() {
        checkoutViewModel = CheckoutViewModel(cart: cart)
    }
}

extension ProductListViewModel {
    fileprivate func bind() {
        cart.itemCount
            .drive(onNext: { [weak self] count in
                self?.cartItemCount = count
            })
            .disposed(by: disposeBag)
    }
}
