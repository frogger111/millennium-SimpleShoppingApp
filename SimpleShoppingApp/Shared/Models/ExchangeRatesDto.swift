//
//  ExchangeRatesDto.swift
//  SimpleShoppingApp
//
//  Created by Tobiasz Parys on 17/09/2025.
//

struct ExchangeRatesDto: Decodable {
    let success: Bool
    let timestamp: Int
    let source: String
    let quotes: [CurrencyPair: Double]

    enum CodingKeys: String, CodingKey {
        case success
        case timestamp
        case source
        case quotes
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        success = try container.decode(Bool.self, forKey: .success)
        timestamp = try container.decode(Int.self, forKey: .timestamp)
        source = try container.decode(String.self, forKey: .source)

        let rawQuotes = try container.decode(
            [String: Double].self,
            forKey: .quotes
        )
        var mappedQuotes: [CurrencyPair: Double] = [:]

        for (key, value) in rawQuotes {
            let lowercasedKey = key.lowercased()
            if let pair = CurrencyPair(rawValue: lowercasedKey) {
                mappedQuotes[pair] = value
            }
        }

        quotes = mappedQuotes
    }
}
