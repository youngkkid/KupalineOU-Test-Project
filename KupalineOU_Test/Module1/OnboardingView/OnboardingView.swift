//
//  OnboardingView.swift
//  KupalineOU_Test
//
//  Created by Илья Ануфриев on 04.02.2026.
//

import SwiftUI

struct OnboardingView: View {
    
    @State private var page = 0
    let totalPages = 3
    
    var body: some View {
        VStack {
            TabView(selection: $page) {
//                 Уточнить про то, что аргумент должен быть интегером
                ForEach(0..<totalPages) { i in
                    Text("Онбординг \(i + 1)")
                        .tag(i)
                }
            }
            .tabViewStyle(.page)
            
            Button(page == totalPages - 1 ? "Начать" : "Далее") {
                if page == totalPages - 1 {
                    UserDefaults.standard.set(true, forKey: "OnboardingFinished")
                } else {
                    page += 1
                }
            }
        }
    }
}

#Preview {
    OnboardingView()
}
