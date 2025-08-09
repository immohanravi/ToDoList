//
//  RegisterView.swift
//  ToDoList
//
//  Created by Karuthapandiaraj.s8424 on 09/08/25.
//

import SwiftUI

struct RegisterView: View {
    

    @StateObject var viewModel = RegisterViewViewModel()
    
    
    var body: some View {
        VStack{
            // Header
            HeaderView(title: "Register", subttitle: "Start organizing todos", angle: -15, background: .orange)
            
            Form{
                TextField("Full Name",text: $viewModel.name)
                    .textFieldStyle(DefaultTextFieldStyle())
                    .autocorrectionDisabled()
                TextField("Email Address",text: $viewModel.email)
                    .textFieldStyle(DefaultTextFieldStyle())
                    .autocapitalization(.none)
                    .autocorrectionDisabled()
                SecureField("Password",text: $viewModel.password)
                    .textFieldStyle(DefaultTextFieldStyle())
                
                TLButton(title: "Register", background: .green){
                    viewModel.register()
                }
            }
            .offset(y:-50)
            
            
            Spacer()
        }
    }
}

#Preview {
    RegisterView()
}
