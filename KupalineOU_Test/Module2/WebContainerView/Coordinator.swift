//
//  Coordinator.swift
//  KupalineOU_Test
//
//  Created by Илья Ануфриев on 06.02.2026.
//

import Foundation
import WebKit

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
    
    func webView(_ webView: WKWebView, didCommit navigation: WKNavigation!) {
        UserDefaults.standard.set(webView.url?.absoluteString, forKey: "savedURL")
    }
    
    func webView(_ webView: WKWebView, createWebViewWith configuration: WKWebViewConfiguration, for navigationAction: WKNavigationAction, windowFeatures: WKWindowFeatures) -> WKWebView? {
        if navigationAction.targetFrame == nil {
            webView.load(navigationAction.request)
        }
        return nil
    }
}
