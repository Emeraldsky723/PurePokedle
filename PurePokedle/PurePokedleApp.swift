//
//  PurePokedleApp.swift
//  PurePokedle
//
//  Created by SCOTT LOZOYA on 12/7/26.
//

import SwiftUI
import SwiftData

@main
struct PurePokedleApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: gameSaverClass.self)
                
        }
    }
}
