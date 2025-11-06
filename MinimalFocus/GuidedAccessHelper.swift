//
//  GuidedAccessHelper.swift
//  MinimalFocus
//
//  Created by Lokesh Pudari on 06/11/25.
//


import UIKit
import Combine

final class GuidedAccessHelper: ObservableObject {
    @Published var isEnabled: Bool = false

    init() {
        updateState()
        // Listen for system notifications when Guided Access changes
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(updateStateFromNotification),
            name: UIAccessibility.guidedAccessStatusDidChangeNotification,
            object: nil
        )
    }

    @objc private func updateStateFromNotification() {
        updateState()
    }

    private func updateState() {
        isEnabled = UIAccessibility.isGuidedAccessEnabled
        print("🔒 Guided Access enabled: \(isEnabled)")
    }
}
