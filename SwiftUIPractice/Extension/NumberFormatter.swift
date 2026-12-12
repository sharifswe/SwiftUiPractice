//
//  NumberFormatter.swift
//  SwiftUIPractice
//
//  Created by Sharif Sharipov on 12/12/26.
//
import Foundation

extension NumberFormatter {
    static func currency(code: String) -> NumberFormatter {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = code
        return formatter
    }
}
