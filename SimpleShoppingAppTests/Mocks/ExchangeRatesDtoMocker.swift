//
//  ExchangeRatesDtoMocker.swift
//  SimpleShoppingApp
//
//  Created by Tobiasz Parys on 17/09/2025.
//

import Foundation

@testable import SimpleShoppingApp

enum ExchangeRatesDtoMocker {
    static func create() throws -> ExchangeRatesDto {
        let jsonData = """
            {
                "success": true,
                "timestamp": 1430401802,
                "source": "USD",
                "quotes": {
                    "USDAED": 3.672982,
                    "USDAFN": 57.8936,
                    "USDALL": 126.1652,
                    "USDAMD": 475.306,
                    "USDANG": 1.78952,
                    "USDAOA": 109.216875,
                    "USDARS": 8.901966,
                    "USDAUD": 1.269072,
                    "USDAWG": 1.792375,
                    "USDAZN": 1.04945,
                    "USDBAM": 1.757305,
                }
            }
            """.data(using: .utf8)!

        return try JSONDecoder()
            .decode(
                ExchangeRatesDto.self,
                from: jsonData
            )
    }
}
