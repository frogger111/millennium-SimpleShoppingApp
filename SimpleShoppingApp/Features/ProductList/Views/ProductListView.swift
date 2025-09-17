//
//  ProductListView.swift
//  SimpleShoppingApp
//
//  Created by Tobiasz Parys on 17/09/2025.
//

import SSFoundation
import SwiftUI

struct ProductListView<ViewModel>: View
where ViewModel: ProductListViewModelProtocol {
    @ObservedObject
    private var viewModel: ViewModel

    init(viewModel: ViewModel) {
        _viewModel = ObservedObject(wrappedValue: viewModel)
    }

    var body: some View {

        NavigationView {
            Group {
                if viewModel.isLoading {
                    ProgressView()
                } else if viewModel.error != nil {
                    errorView
                } else if let products = viewModel.products, !products.isEmpty {
                    VStack(spacing: 0) {
                        productsView(products)
                        Button {
                            viewModel.checkoutTapped()
                        } label: {
                            Text("Checkout")
                        }
                    }

                } else {
                    emptyListView
                }
            }
            .navigationTitle("Products")
            .toolbar {
                Button {
                    viewModel.cartTapped()
                } label: {
                    ZStack(alignment: .topTrailing) {
                        Image(systemName: "cart")
                            .font(.title2)

                        if viewModel.cartItemCount > 0 {
                            Text("\(viewModel.cartItemCount)")
                                .font(.caption2)
                                .foregroundColor(.white)
                                .padding(4)
                                .background(Color.red)
                                .clipShape(Circle())
                                .offset(x: 10, y: -10)
                        }
                    }
                }
            }
        }
        .taskOnce {
            await viewModel.load()
        }
        .sheet(isPresented: $viewModel.cartViewModel.isNotNil()) {
            if let viewModel = viewModel.cartViewModel {
                CartView(viewModel: viewModel)
            }
        }
        .sheet(isPresented: $viewModel.checkoutViewModel.isNotNil()) {
            if let viewModel = viewModel.checkoutViewModel {
                CheckoutView(viewModel: viewModel)
            }
        }
    }

    private var errorView: some View {
        VStack {
            Text("Error loading products")
            Button(action: viewModel.retry) {
                Text("Retry")
            }
        }
    }

    private var emptyListView: some View {
        Text("No products yet")
    }

    private func productsView(_ products: [ProductItem]) -> some View {
        List(products) { product in
            productItemView(product)
        }
    }

    private func productItemView(_ productItem: ProductItem) -> some View {
        HStack {
            Text(productItem.name)
                .frame(maxWidth: .infinity, alignment: .leading)
            Text(productItem.formattedPrice)
            Button {
                viewModel.productTapped(productItem)
            } label: {
                Image(systemName: "cart.fill")
            }
        }
    }
}
