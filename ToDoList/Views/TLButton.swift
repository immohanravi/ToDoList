//
//  TLButton.swift
//  ToDoList
//
//  Created by Karuthapandiaraj.s8424 on 09/08/25.
//

import SwiftUI

struct TLButton: View {
    let title:String
    let background: Color
    let action:() -> Void
    var body: some View {
        Button{
            //Action
            action()
        } label: {
            ZStack{
                RoundedRectangle(cornerRadius: 10)
                    .foregroundColor(background)
                Text(title)
                    .foregroundColor(Color.white)
                    .bold()
            }
        }.padding()
    }
}

#Preview {
    TLButton(title: "Title", background: .blue){}
}
