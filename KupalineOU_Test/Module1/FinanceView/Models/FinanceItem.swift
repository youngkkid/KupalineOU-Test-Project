//
//  FinanceItem.swift
//  KupalineOU_Test
//
//  Created by Илья Ануфриев on 06.02.2026.
//

import Foundation

struct FinanceItem: Identifiable {
    let id = UUID()
    let day: String
    let amount: Double
}
