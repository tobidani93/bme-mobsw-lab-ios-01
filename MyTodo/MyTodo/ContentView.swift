//
//  ContentView.swift
//  MyTodo
//
//  Created by Daniel Tobias on 2026. 02. 26..
//

import SwiftUI

struct ContentView: View {
    @State private var tasks: [TodoItem] = [
        TodoItem(title: "SwiftUI gyakorlás"),
        TodoItem(title: "Vegyél tejet", isCompleted: true),
        TodoItem(title: "Vidd le a szemetet")
    ]
    
    @State private var newTodoTitle: String = ""
    
    var body: some View {
        VStack {
            Text("Teendőim")
                .font(.largeTitle)
            
            List {
                ForEach($tasks) { $task in
                    HStack {
                        Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                            .foregroundColor(task.isCompleted ? Color.green : Color.primary)
                        
                        Text(task.title)
                            .strikethrough(task.isCompleted, color: Color.secondary)
                    }.onTapGesture {
                        task.isCompleted.toggle()
                    }
                }.onDelete(perform: deleteTask)
            }
            
            HStack {
                TextField("Új teendő...", text: $newTodoTitle)
                Button("Hozzáad") {
                    addNewTask()
                }.buttonStyle(.bordered)
            }.padding()
        }
        
    }
    
    private func addNewTask() {
        if newTodoTitle.isEmpty { return }
        let newTask = TodoItem(title: newTodoTitle)
        tasks.append(newTask)
        newTodoTitle = ""
    }
    
    private func deleteTask(offsets: IndexSet) {
        tasks.remove(atOffsets: offsets)
    }
}

#Preview {
    ContentView()
}
