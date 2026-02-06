//
//  BarChartView.swift
//  KupalineOU_Test
//
//  Created by Илья Ануфриев on 04.02.2026.
//

import SwiftUI

struct BarChartView: View {
    let values: [Double]

    var body: some View {
        GeometryReader { geo in
            HStack(alignment: .bottom, spacing: 8) {
                ForEach(values, id: \.self) { value in
                    Rectangle()
                        .fill(Color.blue)
                        .frame(
                            height: geo.size.height * value / (values.max() ?? 1)
                        )
                }
            }
        }
    }
}

#Preview {
    BarChartView(values: [40, 70, 20, 90, 70])
}
