//
//  MinimalFocusApp.swift
//  MinimalFocus
//
//  Created by Lokesh Pudari on 06/11/25.
//

import SwiftUI

@main
struct MinimalFocusApp: App {
    @StateObject private var guidedAccess = GuidedAccessHelper()
    
    var body: some Scene {
        WindowGroup {
            if guidedAccess.isEnabled {
                HomeView()
            } else {
                GuidedAccessView(helper: guidedAccess)
            }
        }
    }
}
