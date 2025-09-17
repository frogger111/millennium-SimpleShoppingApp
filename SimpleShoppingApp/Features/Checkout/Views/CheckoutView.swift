//
//  CheckoutView.swift
//  SimpleShoppingApp
//
//  Created by Tobiasz Parys on 17/09/2025.
//

import SSFoundation
import SwiftUI

struct CheckoutView<ViewModel>: View where ViewModel: CheckoutViewProtocol {
    @ObservedObject
    private var viewModel: ViewModel

    init(viewModel: ViewModel) {
        _viewModel = ObservedObject(wrappedValue: viewModel)
    }

    var body: some View {
        VStack {
            currencyPairsView
            totalCartAmountView
        }
        .padding(.top, 60)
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

    var totalCartAmountView: some View {
        Text("Total price: \(viewModel.totalPrice)")
    }
}
