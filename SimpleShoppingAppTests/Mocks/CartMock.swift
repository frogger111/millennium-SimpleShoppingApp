//
//  CartMock.swift
//  SimpleShoppingApp
//
//  Created by Tobiasz Parys on 17/09/2025.
//
import Foundation
import RxCocoa
import RxSwift

@testable import SimpleShoppingApp

final class CartMock: CartProtocol {
    var itemsSubject = BehaviorSubject<[CartItem]>(value: [])
    var totalPriceSubject = BehaviorSubject<Decimal>(value: 0)

    var items: Driver<[CartItem]> {
        itemsSubject.asDriver(onErrorJustReturn: [])
    }

    var itemCount: Driver<Int> {
        items.map { $0.count }
    }

    var totalPrice: Driver<Decimal> {
        totalPriceSubject.asDriver(onErrorJustReturn: 0)
    }

    var currentCurrencyCode: String = "AED"

    func addItem(id: UUID, name: String, unitPrice: Decimal, quantity: Int) {}
    func removeItem(id: UUID) {}
    func setExchangeRate(for code: CurrencyPair) {
        currentCurrencyCode = code.currencyCode
    }
    func updateExchangeRates(_ exchangeRates: ExchangeRatesDto) {}
}
