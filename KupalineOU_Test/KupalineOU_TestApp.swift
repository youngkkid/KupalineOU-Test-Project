//
//  KupalineOU_TestApp.swift
//  KupalineOU_Test
//
//  Created by Илья Ануфриев on 04.02.2026.
//

import SwiftUI

@main
struct KupalineOU_TestApp: App {
    
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    @StateObject private var appState = AppState()
    
    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(appState)
        }
    }
}
