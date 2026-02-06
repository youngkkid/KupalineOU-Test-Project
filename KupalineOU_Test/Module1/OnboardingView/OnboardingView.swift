import SwiftUI

struct OnboardingView: View {
    
    @EnvironmentObject var appState: AppState
    
    @State private var page = 0
    let totalPages = 3
    
    var body: some View {
        VStack {
            TabView(selection: $page) {
                ForEach(0..<totalPages, id: \.self) { i in
                    VStack(spacing: 20) {
                        Image(systemName: "\(i + 1).circle.fill")
                            .font(.system(size: 100))
                        Text("Текст для онбординга \(i + 1)")
                            .font(.title)
                    }
                    .tag(i)
                }
            }
            .tabViewStyle(.page)
            .indexViewStyle(.page(backgroundDisplayMode: .always))
            
            Button(action: {
                if page == totalPages - 1 {
                    UserDefaults.standard.set(true, forKey: "hasCompletedOnboarding")
                    withAnimation {
                        appState.root = .module1
                    }
                } else {
                    withAnimation {
                        page += 1
                    }
                }
            }) {
                Text(page == totalPages - 1 ? "Начать" : "Далее")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .padding()
        }
    }
}
