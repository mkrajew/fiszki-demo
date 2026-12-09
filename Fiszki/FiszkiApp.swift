//
//  FiszkiApp.swift
//  Fiszki
//
//  Created by Mateusz Krajewski on 09/12/2026.
//

import SwiftUI
import SwiftData

@main
struct FiszkiApp: App {
    var body: some Scene {
        WindowGroup {
            ListaSlowekView()
        }
        // Tworzy bazę danych dla słówek i udostępnia ją wszystkim ekranom.
        .modelContainer(for: Slowko.self)
    }
}
