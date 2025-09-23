//
//  AddTaskView.swift
//  MyToDoList
//
//  Created by Atharv Dwivedi on 25/08/25.
//

import SwiftUI

struct AddTaskView: View {
    
    @State private var taskTitle: String = ""
    @State private var selectedPriority: TaskType = .Normal
    @Binding var tasks: [Task]
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack {
            HStack {
                Text("Task Title")
                    .font(.system(size: 20, weight: .bold))
                    .padding(.top, 30)
                Spacer()
            }
            TextField("Enter your task here", text: $taskTitle)
                .font(.system(size: 20))
                .textFieldStyle(.roundedBorder)
                .padding(.top, 5)
            HStack {
                Text("Priority")
                    .font(.system(size: 20, weight: .bold))
                Spacer()
            }
            .padding(.top, 40)
            HStack {
                Picker("Choose Type", selection: $selectedPriority) {
                    ForEach(TaskType.allCases) { taskType in
                        Text(taskType.title)
                            .tag(taskType)
                    }
                }
                Spacer()
            }
            Button {
                let task = Task(title: taskTitle, type: selectedPriority, isCompleted: false)
                tasks.append(task)
                dismiss()
            } label: {
                Text("Add Task")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.white)
                    .frame(width: 360, height: 50)
                    .background(Color.green)
                    .cornerRadius(10)
            }
            .padding(.top, 10)
            Spacer()
        }
        .padding()
    }
}

#Preview {
    AddTaskView(tasks: .constant([]))
}
