//
//  CartTests.swift
//  SimpleShoppingApp
//
//  Created by Tobiasz Parys on 17/09/2025.
//

import Foundation
import RxBlocking
import Testing

@testable import SimpleShoppingApp

@MainActor
struct CartTests {
    @Test("Cart adds item correctly")
    func cartAddsItem() {
        let cart = Cart(currentCurrencyCode: "AED")
        let productID = UUID()

        cart.addItem(
            id: productID,
            name: "Laptop",
            unitPrice: 1000,
            quantity: 2
        )

        let items = try! cart.items.asObservable().toBlocking(timeout: 1)
            .first()!

        #expect(items.count == 1)
        #expect(items[0].name == "Laptop")
        #expect(items[0].quantity == 2)
        #expect(items[0].convertedPrice == 2000)
        #expect(items[0].currencyCode == "AED")
    }

    @Test("Cart removes item correctly")
    func cartRemovesItem() {
        let cart = Cart(currentCurrencyCode: "AED")
        let productID = UUID()

        cart.addItem(id: productID, name: "Phone", unitPrice: 500, quantity: 1)
        cart.removeItem(id: productID)

        let items = try! cart.items.asObservable().toBlocking(timeout: 1)
            .first()!

        #expect(items.isEmpty)
    }

    @Test("Cart applies exchange rate correctly")
    func cartAppliesExchangeRate() throws {
        let cart = Cart(currentCurrencyCode: "AED")
        let productID = UUID()

        cart.addItem(id: productID, name: "Tablet", unitPrice: 300, quantity: 1)

        let rates = try ExchangeRatesDtoMocker.create()

        cart.updateExchangeRates(rates)
        cart.setExchangeRate(for: .usdaed)

        let items = try cart.items.asObservable().toBlocking(timeout: 1)
            .first()!

        #expect(
            items[0].convertedPrice.rounded(scale: 4)
                == Decimal(string: "1101.8946")
        )
        #expect(items[0].currencyCode == "aed")
    }

    @Test("Cart calculates total price correctly")
    func cartTotalPrice() throws {
        let cart = Cart(currentCurrencyCode: "AED")

        cart.addItem(id: UUID(), name: "Item1", unitPrice: 100, quantity: 2)
        cart.addItem(id: UUID(), name: "Item2", unitPrice: 50, quantity: 1)

        let rates = try ExchangeRatesDtoMocker.create()

        cart.updateExchangeRates(rates)
        cart.setExchangeRate(for: .usdaed)

        let total = try cart.totalPrice.asObservable().toBlocking(timeout: 1)
            .first()!

        let expectedRate = rates.quotes[.usdaed]!
        let expectedTotal = Decimal(250) * Decimal(expectedRate)

        #expect(total.rounded(scale: 4) == expectedTotal.rounded(scale: 4))
    }
}
