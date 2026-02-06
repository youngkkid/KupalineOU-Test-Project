import Foundation

@MainActor
final class AppState: ObservableObject {
    
    enum Root: Equatable {
        case loading
        case onboarding
        case module1
        case module2(url: URL)
    }
    
    @Published var showWebModule = false
    @Published var webURL: URL?
    @Published var root: Root = .loading
    

        init() {}
}
