//
//  SimpleShoppingAppApp.swift
//  SimpleShoppingApp
//
//  Created by Tobiasz Parys on 17/09/2025.
//

import SwiftUI

@main
struct SimpleShoppingAppApp: App {

    private let viewModel = AppViewModel()

    var body: some Scene {
        WindowGroup {
            AppView(viewModel: viewModel)
        }
    }
}
