//
//  ExchangeRatesService.swift
//  SimpleShoppingApp
//
//  Created by Tobiasz Parys on 17/09/2025.
//

import RxSwift

protocol ExchangeRatesServiceProtocol {
    func fetchExchangeRates() async throws -> ExchangeRatesDto
}

final class ExchangeRatesService: ExchangeRatesServiceProtocol {
    private let repository: ExchangeRatesRepositoryProtocol
    private let disposeBag = DisposeBag()

    init(
        repository: ExchangeRatesRepositoryProtocol = ExchangeRatesRepository()
    ) {
        self.repository = repository
    }

    func fetchExchangeRates() async throws -> ExchangeRatesDto {
        try await withCheckedThrowingContinuation { continuation in
            repository
                .fetchExchangeRates()
                .subscribe(
                    onSuccess: { exchangeRates in
                        continuation.resume(returning: exchangeRates)
                    },
                    onFailure: { error in
                        continuation.resume(throwing: error)
                    }
                )
                .disposed(by: disposeBag)
        }
    }
}
