//
//  CowsAndBullsApp.swift
//  CowsAndBulls
//
//  Created by Brendan Chen on 2025.09.10.
//

import SwiftUI

@main
struct CowsAndBullsApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .windowResizability(.contentSize)
        
        // This is a special scene which will automatically take care of
        // creating the dedicated settings view, keyboard shortcuts and everything
        Settings(content: SettingsView.init)
    }
}
