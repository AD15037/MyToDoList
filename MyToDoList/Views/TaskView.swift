//
//  TaskView.swift
//  MyToDoList
//
//  Created by Atharv Dwivedi on 25/08/25.
//

import SwiftUI

struct TaskView: View {
    
    @State private var isTapped = false
    @State private var showFullTask = false
    var task: Task
    
    var body: some View {
        HStack {
            ZStack {
                Circle()
                    .stroke(lineWidth: 2.5)
                    .frame(width: 30, height: 30)
                    .padding(.trailing, 300)
                
                if task.isCompleted == true {
                    Image(systemName: "checkmark", )
                        .padding(.trailing, 300)
                }
                
                Text("\(task.title)")
                    .frame(width: 120, height: 45, alignment: .leading)
                    .cornerRadius(8)
                    .font(.system(size: 20, weight: .semibold))
                    .padding(.trailing, 110)
                
                RoundedRectangle(cornerRadius: 20)
                    .fill(task.type.color)
                    .frame(width: 90, height: 35)
                    .padding(.leading, 250)
                
                Text("\(task.type)")
                    .font(.system(size: 20, weight: .semibold))
                    .padding(.leading, 250)
            }
        }
        .onLongPressGesture(minimumDuration: 0.7) {
            showFullTask = true
        }
        .sheet(isPresented: $showFullTask) {
            Text("\(task.title)")
                .font(.system(size: 30, weight: .semibold))
                .presentationDetents([.medium])
        }
    }
}

#Preview {
    TaskView(task: Task(title: "Finish an Assignment", type: .Optional, isCompleted: false))
}
