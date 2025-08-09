//
//  ContentView.swift
//  ToDoList
//
//  Created by Karuthapandiaraj.s8424 on 09/08/25.
//

import SwiftUI

struct MainView: View {
    @StateObject var viewModel = MainViewViewModel()
    
    var body: some View {
        if viewModel.isSignIn, !viewModel.currentUserId.isEmpty{
            accountView
        }else {
            LoginView()
        .ignoresSafeArea()
        }
           
    }
    
    @ViewBuilder
    var accountView: some View {
        TabView{
            ToDoListView(userId: viewModel.currentUserId)
                .tabItem{
                    Label("Home",systemImage: "house")
                }
            
            ProfileView()
                .tabItem{
                    Label("Profile",systemImage: "person.circle")
                }
            
            
            
        }
    }
}

#Preview {
    MainView()
}
