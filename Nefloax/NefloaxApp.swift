//
//  NefloaxApp.swift
//  Nefloax
//
//  Created by Chad on 5/7/25.
//

import SwiftUI

@main
struct NefloaxApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
