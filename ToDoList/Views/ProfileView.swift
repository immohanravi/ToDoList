//
//  ProfileView.swift
//  ToDoList
//
//  Created by Karuthapandiaraj.s8424 on 09/08/25.
//

import SwiftUI

struct ProfileView: View {
    @StateObject var viewModel = ProfileViewViewModel()
    
    var body: some View {
        NavigationView {
            VStack{
                if let user = viewModel.user{
                    profile(user: user)
                    
                } else {
                    Text("Loading User data...")
                }
                            
                Spacer()
            }
            .navigationTitle("Profile")
        }
        .onAppear{
            viewModel.fetchUser()
        }
    }
    
    
    @ViewBuilder
    func profile(user:User) -> some View {
        // avatar
        Image(systemName: "person.circle")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .foregroundColor(.blue)
            .frame(width: 125,height: 125)
            .padding()
        
        // info: name email member since
        VStack(alignment: .leading){
            HStack {
                Text("Name: ")
                    .bold()
                Text(user.name)
            }.padding()
            HStack {
                Text("Email: ")
                    .bold()
                Text(user.email)
            }.padding()
            HStack {
                Text("Memebr Since: ")
                    .bold()
                Text("\(Date(timeIntervalSince1970:user.joined).formatted(date: .abbreviated,time: .shortened))")
            }
            .padding()
        }
        .padding()
        
        //sign out
        Button("Log out"){
            viewModel.logOut()
        }.tint(.red)
        .padding()
    }
}

#Preview {
    ProfileView()
}
