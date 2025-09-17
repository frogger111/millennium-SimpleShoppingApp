//
//  AppViewModel.swift
//  SimpleShoppingApp
//
//  Created by Tobiasz Parys on 17/09/2025.
//
import SwiftUI

@MainActor
protocol AppViewModelProtocol: ObservableObject {
    var error: Error? { get }
    var isLoading: Bool { get }
    var productsViewModel: ProductListViewModel? { get }

    func load()
    func retry()
}

final class AppViewModel: AppViewModelProtocol {

    @Published
    private(set) var error: Error?

    @Published
    private(set) var isLoading = false

    private(set) var productsViewModel: ProductListViewModel?

    private let exchangeRatesService: ExchangeRatesServiceProtocol

    let cart = Cart(currentCurrencyCode: Constants.Currency.baseCode)

    init(
        exchangeRatesService: ExchangeRatesServiceProtocol =
            ExchangeRatesService()
    ) {
        self.exchangeRatesService = exchangeRatesService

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
                let exchangeRates =
                    try await exchangeRatesService.fetchExchangeRates()
                cart.updateExchangeRates(exchangeRates)
                self.productsViewModel = ProductListViewModel(cart: cart)
            } catch {
                self.error = error
            }
        }
    }

    func retry() {
        load()
    }
}
