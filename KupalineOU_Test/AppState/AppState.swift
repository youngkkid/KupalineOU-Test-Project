import Foundation

final class  AppState: ObservableObject {
    // Переименовать как-нибудь кейсы
    enum Root {
        case module1
        case module2(url: URL)
    }
    
    @Published var root: Root = .module1
    
    init() {
        
    }
    
    func loadModule() {
        if let urlString = UserDefaults.standard.string(forKey: "savedURL"),
           let url = URL(string: urlString) {
               root = .module2(url: url)
               // нейминг ключа 
           } else if UserDefaults.standard.bool(forKey: "forceModule1") {
               root = .module1
        }
    }
}
