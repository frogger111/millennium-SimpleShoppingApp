//
//  CartView.swift
//  SimpleShoppingApp
//
//  Created by Tobiasz Parys on 17/09/2025.
//

import SSFoundation
import SwiftUI

struct CartView<ViewModel>: View where ViewModel: CartViewModelProtocol {
    @ObservedObject
    private var viewModel: ViewModel

    init(viewModel: ViewModel) {
        _viewModel = ObservedObject(wrappedValue: viewModel)
    }

    var body: some View {
        VStack {
            if !viewModel.cartItems.isEmpty {
                currencyPairsView.padding(.top, 60)
                cartItemsView(viewModel.cartItems)
            } else {
                emptyListView
            }
        }
        .navigationTitle("Cart")
    }

    private var emptyListView: some View {
        Text("Cart is empty")
    }

    private func cartItemsView(_ products: [CartItem]) -> some View {
        VStack {
            List(products) { product in
                cartItemView(product)
            }
            if let totalPrice = viewModel.totalPrice {
                Text("Total amount: \(totalPrice) \(viewModel.currencyCode)")
            }
        }
    }

    private var currencyPairsView: some View {
        ScrollView(.horizontal) {
            HStack {
                ForEach(viewModel.currencyPairItems) { pair in
                    Button {
                        viewModel.currencyPairItemTapped(pair)
                    } label: {
                        Text(pair.name)
                    }
                    .padding()
                }
            }
        }

    }

    private func cartItemView(_ cartItem: CartItem) -> some View {
        HStack {
            Text(cartItem.name)
                .frame(
                    maxWidth: .infinity,
                    alignment: .leading
                )
            Text("Quantity: \(cartItem.quantity)")
            Text(
                "Total price: \(cartItem.convertedPrice.formattedCurrency(code: cartItem.currencyCode))"
            )

            Button {
                viewModel.removeCartItemTapped(cartItem)
            } label: {
                Image(systemName: "minus.circle")
            }
        }
    }
}
