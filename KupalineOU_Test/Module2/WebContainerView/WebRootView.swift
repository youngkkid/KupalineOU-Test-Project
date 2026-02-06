//
//  WebRootView.swift
//  KupalineOU_Test
//
//  Created by Илья Ануфриев on 05.02.2026.
//

import SwiftUI

struct WebRootView: UIViewControllerRepresentable {
    
    let url: URL
    
    static func dismantleUIViewController(_ uiViewController: UIViewController, coordinator: ()) {
        AppDelegate.orientationLock = .portrait
    }
    
    func makeUIViewController(context: Context) -> UIViewController {
        AppDelegate.orientationLock = .all
        
        let webView = WebContainerView(url: url)
        let controller = WebHostingController(rootView: webView)
        controller.modalPresentationStyle = .fullScreen
        return controller
    }
    
    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}
}
