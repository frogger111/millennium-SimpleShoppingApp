//
//  CheckoutViewModel.swift
//  SimpleShoppingApp
//
//  Created by Tobiasz Parys on 17/09/2025.
//

import RxSwift
import SwiftUI

protocol CheckoutViewProtocol: ObservableObject {
    var currencyPairItems: [CurrencyPairItem] { get }
    var totalPrice: String { get }

    func currencyPairItemTapped(_ currencyPairItem: CurrencyPairItem)
}

final class CheckoutViewModel: CheckoutViewProtocol {
    @Published
    private(set) var currencyPairItems: [CurrencyPairItem]

    @Published
    private(set) var totalPrice: String = ""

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
}

extension CheckoutViewModel {
    private func bind() {
        cart.totalPrice
            .drive(onNext: { [weak self] total in
                guard let self else { return }
                if total == 0 {
                    totalPrice = ""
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
