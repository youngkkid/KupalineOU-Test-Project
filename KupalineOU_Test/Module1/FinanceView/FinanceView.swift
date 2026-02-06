//
//  FinanceView.swift
//  KupalineOU_Test
//
//  Created by Илья Ануфриев on 04.02.2026.
//

import SwiftUI

struct FinanceView: View {
    
    private let items: [FinanceItem] = [
        FinanceItem(day: "Пн", amount: 40),
        FinanceItem(day: "Вт", amount: -20),
        FinanceItem(day: "Ср", amount: 70),
        FinanceItem(day: "Чт", amount: -10),
        FinanceItem(day: "Пт", amount: 90),
        FinanceItem(day: "Сб", amount: -10),
        FinanceItem(day: "Вс", amount: -40)
    ]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                
                VStack(alignment: .leading, spacing: 12) {
                    Text("Статистика")
                        .font(.headline)
                    
                    BarChartView(values: [40, 20, 70, 60, 80, 50, 20])
                        .frame(height: 200)
                }
                .padding()
                .background(Color(.secondarySystemBackground))
                .cornerRadius(16)
                
                VStack(alignment: .leading, spacing: 12) {
                    Text("История операций")
                        .font(.headline)
                    
                    
                    ForEach(items) { item in
                        HStack {
                            VStack(alignment: .leading) {
                                Text(item.day)
                                    .font(.subheadline)
                                
                                Text(item.amount >= 0 ? "Доход" : "Расход")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            
                            Spacer()
                            
                            Text("\(item.amount, specifier: "%.0f") $")
                                .font(.headline)
                                .foregroundColor(item.amount >= 0 ? .green : .red)
                        }
                        .padding(.vertical, 8)
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Финансы")
    }
}


#Preview {
    FinanceView()
}
