//
//  WebHostingController.swift
//  KupalineOU_Test
//
//  Created by Илья Ануфриев on 05.02.2026.
//

import SwiftUI

final class WebHostingController<Content: View>: UIHostingController<Content> {
    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        .all
    }
    
    override var shouldAutorotate: Bool {
        true
    }
}
