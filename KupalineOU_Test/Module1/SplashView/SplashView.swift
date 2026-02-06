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
        do {
            guard let url = URL(string: "https://drive.google.com/uc?export=download&id=13935lF1Cs8cRQOYRp6pnkK-TalBW5EyU") else { return }
            let (data, _) = try await URLSession.shared.data(from: url)
            let json = try JSONDecoder().decode(WebJSON.self, from: data)
            
            if let link = URL(string: json.url) {
                UserDefaults.standard.set(link.absoluteString, forKey: "savedURL")
                await MainActor.run {
                    appState.root = .module2(url: link)
                }
            } else {
                await checkOnboardingAndGo()
            }
        } catch {
            await checkOnboardingAndGo()
        }
    }

    private func checkOnboardingAndGo() async {
        let isFinished = UserDefaults.standard.bool(forKey: "hasCompletedOnboarding")
        await MainActor.run {
            appState.root = isFinished ? .module1 : .onboarding
        }
    }
}



