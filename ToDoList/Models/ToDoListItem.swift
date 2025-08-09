//
//  ToDoListItem.swift
//  ToDoList
//
//  Created by Karuthapandiaraj.s8424 on 09/08/25.
//

import Foundation

struct ToDoListItem:Codable, Identifiable {
    let id:String
    let title:String
    let dueDate:TimeInterval
    let createdDate: TimeInterval
    var isDone:Bool
    
    mutating func setDone(_ state: Bool){
        isDone = state
    }
}
