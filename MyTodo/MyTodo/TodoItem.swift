//
//  TodoItem.swift
//  MyTodo
//
//  Created by Daniel Tobias on 2026. 02. 26..
//
import Foundation

struct TodoItem: Identifiable {
    let id = UUID()
    var title: String
    var isCompleted: Bool = false
}
