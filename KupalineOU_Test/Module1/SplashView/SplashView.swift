//
//  SwiftUIView.swift
//  KupalineOU_Test
//
//  Created by Илья Ануфриев on 04.02.2026.
//

import SwiftUI

struct SplashView: View {
    
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        ProgressView()
            .scaleEffect(2)
            .task {
                await loadConfig()
            }
    }
    
    func loadConfig() async {
        // вынести ссылку в отдельные файлы, чтобы не хардкодить
        do {
            guard let url = URL(string: "https://drive.google.com/uc?export=download&id=13935lF1Cs8cRQOYRp6pnkK-TalBW5EyU") else {
                return
            }
            
            let (data, _ ) = try await URLSession.shared.data(from: url)
            let json = try JSONDecoder().decode(Config.self, from: data)
            
            guard let link = URL(string: json.url) else {
                throw URLError(.badURL)
            }
//            НЕЙМИНГ КЛЮЧА!!!!!
            UserDefaults.standard.set(link.absoluteString, forKey: "savedURL")
            await MainActor.run {
                appState.root = .module2(url: link)
            }
            
        } catch {
            // ТАКЖЕ НЕ ЗАБЫТЬ ПОМЕНЯТЬ КЛЮЧ!!!!!
            UserDefaults.standard.set(true, forKey: "forceModule1")
            await MainActor.run {
                appState.root = .module1
            }
        }
    }
    
    // вынести в отдельный файл
    struct Config: Decodable {
        let url: String
    }
}

// УТОЧНИТЬ, как правильно сделать превью????
#Preview {
    SplashView()
}
