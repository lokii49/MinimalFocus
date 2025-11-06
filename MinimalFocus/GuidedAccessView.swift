//
//  GuidedAccessView.swift
//  MinimalFocus
//
//  Created by Lokesh Pudari on 06/11/25.
//


import SwiftUI
import Combine

struct GuidedAccessView: View {
    @ObservedObject var helper = GuidedAccessHelper()

    var body: some View {
        VStack(spacing: 30) {
            Text("🔒 Enable Guided Access")
                .font(.largeTitle.bold())
                .multilineTextAlignment(.center)

            Text("""
            Guided Access keeps you focused by locking your iPhone to a single app.

            Please enable it manually before continuing:
            1. Open **Settings → Accessibility → Guided Access**
            2. Turn **ON Guided Access**
            3. Set a **passcode** (optional)
            4. Then **triple-click the side or home button** to start Guided Access for this app.
            """)
            .multilineTextAlignment(.leading)
            .padding()

            Button("I've Enabled Guided Access") {
                helper.objectWillChange.send() // force UI refresh
            }
            .buttonStyle(.borderedProminent)

            if helper.isEnabled {
                Text("✅ Guided Access is active!").font(.headline)
            } else {
                Text("🚫 Guided Access not detected.").foregroundStyle(.secondary)
            }
        }
        .padding()
    }
}
