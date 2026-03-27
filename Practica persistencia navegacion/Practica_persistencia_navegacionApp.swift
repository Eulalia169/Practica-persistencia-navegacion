//
//  Practica_persistencia_navegacionApp.swift
//  Practica persistencia navegacion
//
//  Created by Equipo 3 on 11/3/26.
//

import SwiftUI

@main
struct Practica_persistencia_navegacionApp: App {
    @State private var manager = AppManager()
    
    var body: some Scene {
        WindowGroup {
            VistaOnboarding()
                .environment(manager)
        }
    }
}
