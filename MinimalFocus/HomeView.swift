//
//  HomeView.swift
//  MinimalFocus
//
//  Created by Lokesh Pudari on 06/11/25.
//


import SwiftUI

struct HomeView: View {
    @State private var focusOn = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 40) {
                Text("🧘‍♂️ Minimal Focus")
                    .font(.largeTitle.bold())
                
                Text(focusOn ? "Focus is ON" : "Focus is OFF")
                    .font(.headline)
                
                HStack(spacing: 20) {
                    Button("Start Focus") {
                        focusOn = true
                        print("Focus started")
                    }
                    .buttonStyle(.borderedProminent)
                    
                    Button("Stop Focus") {
                        focusOn = false
                        print("Focus stopped")
                    }
                    .buttonStyle(.bordered)
                }
                
                Divider().padding(.vertical)
                
                NavigationLink("📱 Open Apps") {
                    LauncherView()
                }
                .buttonStyle(.bordered)
                
                NavigationLink("⏱ Focus Timer") {
                    FocusTimerView()
                }
                .buttonStyle(.bordered)
                
                Spacer()
            }
            .padding()
            .navigationTitle("Home")
        }
    }
}

#Preview {
    HomeView()
}
