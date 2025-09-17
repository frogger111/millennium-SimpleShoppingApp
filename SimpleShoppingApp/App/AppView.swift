//
//  AppView.swift
//  SimpleShoppingApp
//
//  Created by Tobiasz Parys on 17/09/2025.
//

import SSFoundation
import SwiftUI

struct AppView<ViewModel>: View where ViewModel: AppViewModelProtocol {
    @ObservedObject
    private var viewModel: ViewModel

    init(viewModel: ViewModel) {
        _viewModel = ObservedObject(wrappedValue: viewModel)
    }

    var body: some View {
        Group {
            if viewModel.isLoading {
                ProgressView()
            } else if viewModel.error != nil {
                errorView
            } else if let viewModel = viewModel.productsViewModel {
                ProductListView(viewModel: viewModel)
            }
        }
        .taskOnce {
            await viewModel.load()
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
}
