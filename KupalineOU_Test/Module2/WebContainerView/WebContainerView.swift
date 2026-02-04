//
//  WebContainerView.swift
//  KupalineOU_Test
//
//  Created by Илья Ануфриев on 04.02.2026.
//

import SwiftUI
import WebKit

struct WebContainerView: UIViewRepresentable {
    
    let url: URL
    
    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.websiteDataStore = .default()
        config.allowsInlineMediaPlayback = true
        config.preferences.javaScriptCanOpenWindowsAutomatically = true
        
        let webView = WKWebView(frame: .zero, configuration: config)
        webView.navigationDelegate = context.coordinator
        webView.uiDelegate = context.coordinator
        
        let swipeBack = UISwipeGestureRecognizer(
            target: context.coordinator,
            action: #selector(Coordinator.goBack)
        )
        swipeBack.direction = .right
        
        let swipeForward = UISwipeGestureRecognizer(
            target: context.coordinator,
            action: #selector(Coordinator.goForward)
        )
        swipeForward.direction = .left
        
        webView.addGestureRecognizer(swipeBack)
        webView.addGestureRecognizer(swipeForward)
        
        let refresh = UIRefreshControl()
        refresh.addTarget(context.coordinator, action: #selector(Coordinator.refresh), for: .valueChanged)
        webView.scrollView.refreshControl = refresh
        
        
        
        webView.load(URLRequest(url: url))
        context.coordinator.webView = webView
        
        return webView
    }
    
    func updateUIView(_ uiView: WKWebView, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator()
    }
    
    final class Coordinator: NSObject, WKNavigationDelegate, WKUIDelegate {
        
        weak var webView: WKWebView?
        
        @objc func goBack() {
            webView?.goBack()
        }
        
        @objc func goForward() {
            webView?.goForward()
        }
        
        @objc func refresh() {
            webView?.reload()
            webView?.scrollView.refreshControl?.endRefreshing()
        }
        
        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            UserDefaults.standard.set(webView.url?.absoluteString, forKey: "savedURL")
        }
        
        func webView(_ webView: WKWebView, createWebViewWith configuration: WKWebViewConfiguration, for navigationAction: WKNavigationAction, windowFeatures: WKWindowFeatures) -> WKWebView? {
            if navigationAction.targetFrame == nil {
                webView.load(navigationAction.request)
            }
            return nil
        }
    }
    

    

}

