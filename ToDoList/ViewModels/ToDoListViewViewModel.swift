//
//  ToDoListViewViewModel.swift
//  ToDoList
//
//  Created by Karuthapandiaraj.s8424 on 09/08/25.
//


import FirebaseFirestore
import Foundation


/// viewmodel for list of items view
/// Primary tab

class ToDoListViewViewModel:ObservableObject{
    @Published var showingNewItemView = false
    private var userId:String
    
    init(userId:String){
        self.userId = userId
    }
    
    
    func delete(id:String){
        let db = Firestore.firestore()
        db.collection("users")
            .document(userId)
            .collection("todos")
            .document(id)
            .delete()
    }
}
