//
//  AppDelegate.swift
//  KupalineOU_Test
//
//  Created by Илья Ануфриев on 05.02.2026.
//

import UIKit

final class AppDelegate: NSObject, UIApplicationDelegate {
    
    static var orientationLock: UIInterfaceOrientationMask = .portrait
    
    func application( _ application: UIApplication, supportedInterfaceOrientationsFor window: UIWindow?) -> UIInterfaceOrientationMask {
        Self.orientationLock
    }
}
