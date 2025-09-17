//
//  ExchangeRatesRepository.swift
//  SimpleShoppingApp
//
//  Created by Tobiasz Parys on 17/09/2025.
//

import Foundation
import RxSwift

protocol ExchangeRatesRepositoryProtocol {
    func fetchExchangeRates() -> Single<ExchangeRatesDto>
}

final class ExchangeRatesRepository: ExchangeRatesRepositoryProtocol {

    enum Error: Swift.Error {
        case notFound
    }

    func fetchExchangeRates() -> Single<ExchangeRatesDto> {
        return Single.create { single in
            guard
                let path = Bundle.main.path(
                    forResource: "MockCurrencyResponse",
                    ofType: "json"
                ),
                let data = try? Data(contentsOf: URL(fileURLWithPath: path))
            else {
                single(.failure(Error.notFound))
                return Disposables.create()
            }

            do {
                let rates = try JSONDecoder().decode(
                    ExchangeRatesDto.self,
                    from: data
                )
                single(.success(rates))
            } catch {
                single(.failure(error))
            }

            return Disposables.create()
        }
    }
}
