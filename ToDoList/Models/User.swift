//
//  User.swift
//  ToDoList
//
//  Created by Karuthapandiaraj.s8424 on 09/08/25.
//

import Foundation

struct User:Codable{
    let id:String
    let name:String
    let email:String
    let joined:TimeInterval
}
