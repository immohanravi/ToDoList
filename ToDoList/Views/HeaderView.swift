//
//  HeaderView.swift
//  ToDoList
//
//  Created by Karuthapandiaraj.s8424 on 09/08/25.
//

import SwiftUI

struct HeaderView: View {
    let title:String
    let subttitle:String
    let angle:Double
    let background:Color
    
    var body: some View {
        ZStack{
            RoundedRectangle(cornerRadius: 0)
                .foregroundColor(background)
                .rotationEffect(Angle(degrees: angle))
            VStack{
                Text(title)
                    .font(.system(size: 50))
                    .foregroundColor(Color.white)
                    .bold()
                Text(subttitle)
                    .font(.system(size: 30))
                    .foregroundColor(Color.white)
            }
            .padding(.top,80)
        }
        .frame(width:UIScreen.main.bounds.width * 3,height: 350)
        .offset(y:-150)

    }
}

#Preview {
    HeaderView(
        title: "Title", subttitle: "Subtitle", angle: 15, background: .blue
        
    )
}
