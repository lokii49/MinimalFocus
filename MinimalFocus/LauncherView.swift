//
//  LauncherView.swift
//  MinimalFocus
//
//  Created by Lokesh Pudari on 06/11/25.
//


import SwiftUI

struct LauncherView: View {
    private let launcher = LauncherService()
    private let apps = ["Phone", "Music", "Maps", "Messages", "Notes", "Clock", "Safari"]
    
    var body: some View {
        List(apps, id: \.self) { app in
            Button(app) {
                launcher.openApp(named: app)
            }
            .font(.title3)
        }
        .navigationTitle("Open Apps")
    }
}


#Preview {
    LauncherView()
}
