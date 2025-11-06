//
//  FocusTimerManager.swift
//  MinimalFocus
//
//  Created by Lokesh Pudari on 06/11/25.
//


import SwiftUI
import Combine

final class FocusTimerManager: ObservableObject {
    @Published var isRunning = false
    @Published var remainingSeconds: Int = 0
    @Published var totalSeconds: Int = 0

    private var timer: Timer?
    
    func start(durationMinutes: Int) {
        totalSeconds = durationMinutes * 60
        remainingSeconds = totalSeconds
        isRunning = true
        
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            self.tick()
        }
    }
    
    func stop() {
        timer?.invalidate()
        timer = nil
        isRunning = false
    }
    
    private func tick() {
        if remainingSeconds > 0 {
            remainingSeconds -= 1
        } else {
            stop()
            // Optional: vibrate or show alert
            //AudioServicesPlaySystemSound(SystemSoundID(1005))
        }
    }
}
