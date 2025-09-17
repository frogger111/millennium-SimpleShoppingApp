//
//  CartViewModel.swift
//  SimpleShoppingApp
//
//  Created by Tobiasz Parys on 17/09/2025.
//

import RxSwift
import SwiftUI

protocol CartViewModelProtocol: ObservableObject {
    var cartItems: [CartItem] { get }
    var currencyPairItems: [CurrencyPairItem] { get }
    var totalPrice: String? { get }
    var currencyCode: String { get }

    func currencyPairItemTapped(_ currencyPairItem: CurrencyPairItem)
    func removeCartItemTapped(_ cartItem: CartItem)
}

final class CartViewModel: CartViewModelProtocol {
    @Published
    private(set) var cartItems: [CartItem] = []

    @Published
    private(set) var currencyPairItems: [CurrencyPairItem]

    @Published
    private(set) var totalPrice: String?

    @Published
    private(set) var currencyCode: String

    private let cart: any CartProtocol
    private let disposeBag = DisposeBag()

    init(cart: any CartProtocol) {
        self.cart = cart
        currencyPairItems = CurrencyPair.allCases.map {
            CurrencyPairItem(currencyPair: $0)
        }
        currencyCode = cart.currentCurrencyCode
        bind()
    }

    func currencyPairItemTapped(_ currencyPairItem: CurrencyPairItem) {
        currencyCode = currencyPairItem.currencyPair.currencyCode
        cart.setExchangeRate(for: currencyPairItem.currencyPair)
    }

    func removeCartItemTapped(_ cartItem: CartItem) {
        cart.removeItem(id: cartItem.id)
    }
}

extension CartViewModel {
    private func bind() {
        cart.items
            .drive(onNext: { [weak self] cartItems in
                self?.cartItems = cartItems
            })
            .disposed(by: disposeBag)

        cart.totalPrice
            .drive(onNext: { [weak self] total in
                guard let self else { return }
                if total == 0 {
                    totalPrice = nil
                } else {
                    totalPrice = total.formattedCurrency(
                        code: self.currencyCode,
                        locale: Locale(identifier: Constants.Currency.defaultLocale)
                    )
                }
            })
            .disposed(by: disposeBag)
    }
}
