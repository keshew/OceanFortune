import SwiftUI

@main
struct OceanFortuneApp: App {
    
    init() {
        let stats = UserDefaultsManager.shared
        let key = "didAddInitialCoin2s"
        if !UserDefaults.standard.bool(forKey: key) {
            stats.coins += 5000
            UserDefaults.standard.set(true, forKey: "isMusicOn")
            UserDefaults.standard.set(true, forKey: key)
        }
    }
    
    var body: some Scene {
        WindowGroup {
            Loading()
        }
    }
}
