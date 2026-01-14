//
//  GoblinzApp.swift
//  Goblinz
//
//  Created by Dean Turpin on 14/01/2026.
//

import SwiftUI

@main
struct GoblinzApp: App {
    private let hostModel = AudioUnitHostModel()

    var body: some Scene {
        WindowGroup {
            ContentView(hostModel: hostModel)
        }
    }
}
