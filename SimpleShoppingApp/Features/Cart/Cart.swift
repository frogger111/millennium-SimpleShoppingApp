//
//  Cart.swift
//  SimpleShoppingApp
//
//  Created by Tobiasz Parys on 17/09/2025.
//
import Foundation
import RxCocoa
import RxSwift

protocol CartProtocol {
    var items: Driver<[CartItem]> { get }
    var itemCount: Driver<Int> { get }
    var totalPrice: Driver<Decimal> { get }
    var currentCurrencyCode: String { get }

    func addItem(id: UUID, name: String, unitPrice: Decimal, quantity: Int)
    func removeItem(id: UUID)
    func setExchangeRate(for code: CurrencyPair)
    func updateExchangeRates(_ exchangeRates: ExchangeRatesDto)
}

final class Cart: CartProtocol {
    var items: Driver<[CartItem]> {
        Observable.combineLatest(itemsRelay, exchangeRateRelay)
            .map { items, rate in
                items.map { item in
                    var converted = item
                    converted.convertedPrice = item.totalPrice * Decimal(rate)
                    converted.currencyCode = self.currentCurrencyCode
                    return converted
                }
            }
            .asDriver(onErrorJustReturn: [])
    }

    var itemCount: Driver<Int> {
        itemsRelay
            .map { $0.count }
            .asDriver(onErrorJustReturn: 0)
    }

    var totalPrice: Driver<Decimal> {
        Observable.combineLatest(itemsRelay, exchangeRateRelay)
            .map { items, rate in
                items.reduce(Decimal(0)) { sum, item in
                    sum + item.totalPrice * Decimal(rate)
                }
            }
            .asDriver(onErrorJustReturn: 0)
    }

    private(set) var currentCurrencyCode: String
    private var exchangeRates: ExchangeRatesDto?

    private let itemsRelay = BehaviorRelay<[CartItem]>(value: [])
    private let exchangeRateRelay = BehaviorRelay<Double>(value: 1.0)

    init(currentCurrencyCode: String) {
        self.currentCurrencyCode = currentCurrencyCode
    }

    func addItem(id: UUID, name: String, unitPrice: Decimal, quantity: Int) {
        var currentItems = itemsRelay.value

        if let index = currentItems.firstIndex(where: { $0.id == id }) {
            currentItems[index].quantity += quantity
        } else {
            let newItem = CartItem(
                id: id,
                name: name,
                unitPrice: unitPrice,
                quantity: quantity,
                currencyCode: currentCurrencyCode
            )
            currentItems.append(newItem)
        }

        itemsRelay.accept(currentItems)
    }

    func removeItem(id: UUID) {
        let updatedItems = itemsRelay.value.filter { $0.id != id }
        itemsRelay.accept(updatedItems)
    }

    func setExchangeRate(for code: CurrencyPair) {
        let rate = exchangeRates?.quotes[code] ?? 1.0
        currentCurrencyCode = code.currencyCode
        exchangeRateRelay.accept(rate)
    }

    func updateExchangeRates(_ exchangeRates: ExchangeRatesDto) {
        self.exchangeRates = exchangeRates
    }
}
