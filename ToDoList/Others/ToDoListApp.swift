//
//  ToDoListApp.swift
//  ToDoList
//
//  Created by Karuthapandiaraj.s8424 on 09/08/25.
//

import FirebaseCore
import SwiftUI

@main
struct ToDoListApp: App {
    init(){
        FirebaseApp.configure()
    }
    var body: some Scene {
        WindowGroup {
            MainView()
        }
    }
}
