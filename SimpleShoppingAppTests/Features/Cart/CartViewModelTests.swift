//
//  CartViewModelTests.swift
//  SimpleShoppingApp
//
//  Created by Tobiasz Parys on 17/09/2025.
//
import Foundation
import Testing

@testable import SimpleShoppingApp

@MainActor
struct CartViewModelTests {
    @Test("CartViewModel updates cartItems and totalPrice")
    func cartViewModelUpdatesCorrectly() async throws {
        let cartMock = CartMock()
        let viewModel = CartViewModel(cart: cartMock)

        let item = CartItem(
            id: UUID(),
            name: "MacBook",
            unitPrice: 1000,
            quantity: 1,
            convertedPrice: 3672.98,
            currencyCode: "AED"
        )
        cartMock.itemsSubject.onNext([item])
        cartMock.totalPriceSubject.onNext(Decimal(string: "3672.98")!)

        try await Task.sleep(for: .seconds(1))

        #expect(viewModel.cartItems.count == 1)
        #expect(viewModel.cartItems[0].name == "MacBook")
        #expect(viewModel.totalPrice == "3,672.98")
    }

    @Test("CartViewModel updates currencyCode on tap")
    func cartViewModelUpdatesCurrencyCode() {
        let cartMock = CartMock()
        let viewModel = CartViewModel(cart: cartMock)

        let tapped = CurrencyPairItem(currencyPair: .usdaud)
        viewModel.currencyPairItemTapped(tapped)

        #expect(viewModel.currencyCode == "aud")
        #expect(cartMock.currentCurrencyCode == "aud")
    }
}
