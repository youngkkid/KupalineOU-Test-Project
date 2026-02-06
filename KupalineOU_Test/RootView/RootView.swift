import SwiftUI

struct RootView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        Group {
            switch appState.root {
            case .loading:
                SplashView()
            case .onboarding:
                OnboardingView()
            case .module1:
                FinanceView()
            case .module2:
                SplashView()
            }
        }
        .onChange(of: appState.root) { newValue in
            if case .module2(let url) = newValue {
                appState.webURL = url
                appState.showWebModule = true
            }
        }
        .fullScreenCover(isPresented: $appState.showWebModule) {
            if let url = appState.webURL {
                WebRootView(url: url)
            }
        }
    }
}

