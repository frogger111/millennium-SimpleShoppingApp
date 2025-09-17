//
//  OnceModifier.swift
//  SSFoundation
//
//  Created by Tobiasz Parys on 17/09/2025.
//

import SwiftUI

private struct TaskOnceViewModifier: ViewModifier {
    let action: () async -> Void

    init(_ action: @escaping @Sendable () async -> Void) {
        self.action = action
    }

    @State
    private var hasRun = false

    func body(content: Content) -> some View {
        content.task {
            guard !hasRun else { return }

            hasRun = true
            await action()
        }
    }
}

extension View {
    public func taskOnce(_ action: @escaping @Sendable () async -> Void)
        -> some View
    {
        modifier(TaskOnceViewModifier(action))
    }
}
