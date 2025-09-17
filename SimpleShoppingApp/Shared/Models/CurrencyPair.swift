//
//  CurrencyPair.swift
//  SimpleShoppingApp
//
//  Created by Tobiasz Parys on 17/09/2025.
//

enum CurrencyPair: String, CaseIterable {
    case usdaed
    case usdafn
    case usdall
    case usdamd
    case usdang
    case usdaoa
    case usdars
    case usdaud
    case usdawg
    case usdazn
    case usdbam

    enum CodingKeys: String, CodingKey {
        case usdaed = "USDAED"
        case usdafn = "USDAFN"
        case usdall = "USDALL"
        case usdamd = "USDAMD"
        case usdang = "USDANG"
        case usdaoa = "USDAOA"
        case usdars = "USDARS"
        case usdaud = "USDAUD"
        case usdawg = "USDAWG"
        case usdazn = "USDAZN"
        case usdbam = "USDBAM"
    }

    var currencyCode: String {
        rawValue.lowercased().replacingOccurrences(of: "usd", with: "")
    }
}
