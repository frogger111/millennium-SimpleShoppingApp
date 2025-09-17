//
//  Binding+Extensions.swift
//  SSFoundation
//
//  Created by Tobiasz Parys on 17/09/2025.
//

import SwiftUI

extension Binding {
    public func isNotNil<T>() -> Binding<Bool> where Value == T? {
        .init {
            wrappedValue != nil
        } set: { newValue in
            guard !newValue else { return }
            wrappedValue = nil
        }
    }
}
