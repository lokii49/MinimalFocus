//
//  FocusTimerView.swift
//  MinimalFocus
//
//  Created by Lokesh Pudari on 06/11/25.
//

import SwiftUI
import AVFoundation

struct FocusTimerView: View {
    @StateObject private var timerManager = FocusTimerManager()
    @State private var selectedMinutes = 25
    
    private var progress: Double {
        guard timerManager.totalSeconds > 0 else { return 0 }
        return Double(timerManager.remainingSeconds) / Double(timerManager.totalSeconds)
    }

    var body: some View {
        VStack(spacing: 32) {
            Text("🕒 Focus Timer")
                .font(.largeTitle.bold())
            
            if timerManager.isRunning {
                Text("Remaining: \(formatTime(timerManager.remainingSeconds))")
                    .font(.system(size: 32, weight: .medium, design: .monospaced))
                
                ProgressView(value: progress)
                    .progressViewStyle(.linear)
                    .tint(.green)
                    .padding(.horizontal)
                
                Button("End Session") {
                    timerManager.stop()
                }
                .buttonStyle(.borderedProminent)
                .tint(.red)
            } else {
                VStack(spacing: 16) {
                    Stepper("Duration: \(selectedMinutes) minutes",
                            value: $selectedMinutes,
                            in: 5...120, step: 5)
                        .padding(.horizontal)
                    
                    Button("Start Focus Session") {
                        timerManager.start(durationMinutes: selectedMinutes)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.green)
                }
            }
            
            Spacer()
        }
        .padding()
        .navigationTitle("Focus Timer")
    }
    
    private func formatTime(_ seconds: Int) -> String {
        let minutes = seconds / 60
        let secs = seconds % 60
        return String(format: "%02d:%02d", minutes, secs)
    }
}
