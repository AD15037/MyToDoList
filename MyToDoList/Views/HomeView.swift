//
//  ContentView.swift
//  MyToDoList
//
//  Created by Atharv Dwivedi on 22/08/25.
//

import SwiftUI

struct HomeView: View {
    
    @State private var showAddTaskView = false
    @State private var showFullTask = false
    @State private var tasks: [Task] = [
    Task(title: "Eat Vada Pav", type: .Optional, isCompleted: false),
    Task(title: "Go for a Walk", type: .Urgent, isCompleted: false),
    Task(title: "Finish an Assignment", type: .Normal, isCompleted: false)]
    
    var body: some View {
        VStack {
            HStack {
                Spacer()
                Button {
                    showAddTaskView = true
                } label: {
                    Image(systemName: "plus")
                        .padding([.horizontal, .top])
                }
            }
            .sheet(isPresented: $showAddTaskView) {
                AddTaskView(tasks: $tasks)
            }
            Text("Tasks")
                .font(.system(size: 40, weight: .bold))
                .padding(30)
            Spacer()
            List {
                ForEach($tasks) { $task in
                    Button {
                        task.isCompleted.toggle()
                    } label: {
                        TaskView(task: task)
                            .foregroundStyle(Color.black)
                    }
                    .contextMenu {
                        Text("\(task.title)")
                    }
                }
            }
        }
    }
}

#Preview {
    HomeView()
}
