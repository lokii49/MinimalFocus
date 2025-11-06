//
//  LauncherService.swift
//  MinimalFocus
//
//  Created by Lokesh Pudari on 06/11/25.
//


import UIKit
import SwiftUI

final class LauncherService {
    
    /// Attempts to open a system app by friendly name.
    func openApp(named name: String) {
        guard let url = urlForApp(name) else {
            print("⚠️ No known URL scheme for \(name)")
            showAlert(title: "Unsupported", message: "\(name) cannot be opened directly.")
            return
        }
        
        if UIApplication.shared.canOpenURL(url) {
            UIApplication.shared.open(url, options: [:]) { success in
                if success {
                    print("✅ Opened \(name)")
                } else {
                    self.showAlert(title: "Error", message: "Could not open \(name).")
                }
            }
        } else {
            print("🚫 Cannot open \(name)")
            showAlert(title: "Not available", message: "\(name) is restricted on this device.")
        }
    }
    
    /// Known mappings for Apple apps.
    private func urlForApp(_ name: String) -> URL? {
        switch name.lowercased() {
        case "phone":    return URL(string: "tel://")
        case "music":    return URL(string: "music://")
        case "maps":     return URL(string: "maps://")
        case "messages": return URL(string: "sms://")
        case "safari":   return URL(string: "http://apple.com")
            
        // ⚙️ Notes and Clock (best-effort)
        case "notes":    return URL(string: "mobilenotes://") ?? URL(string: "shareddocuments://")
        case "clock":    return URL(string: "clock-alarm://") ?? URL(string: "clock-timer://")
            
        default: return nil
        }
    }
    
    /// Simple system alert fallback for unsupported URLs.
    private func showAlert(title: String, message: String) {
        guard let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let root = scene.windows.first?.rootViewController else { return }
        
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        root.present(alert, animated: true)
    }
}
