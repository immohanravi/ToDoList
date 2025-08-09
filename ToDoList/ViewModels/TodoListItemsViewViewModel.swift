//
//  TodoListItemsViewViewModel.swift
//  ToDoList
//
//  Created by Karuthapandiaraj.s8424 on 09/08/25.
//

import FirebaseAuth
import FirebaseFirestore
import Foundation


/// viewmodel for single to do list item view (each row in item list)

class TodoListItemsViewViewModel:ObservableObject{
    
    init(){
        
    }
    
    func toggleIsDone(item:ToDoListItem){
        var itemCopy = item
        itemCopy.setDone(!item.isDone)
        
        guard let uid = Auth.auth().currentUser?.uid else {
            return
        }
        
        let db = Firestore.firestore()
        db.collection("users")
            .document(uid)
            .collection("todos")
            .document(itemCopy.id)
            .setData(itemCopy.asDictionary())
    }
}
