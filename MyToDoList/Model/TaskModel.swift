//
//  TaskModel.swift
//  MyToDoList
//
//  Created by Atharv Dwivedi on 27/08/25.
//

import Foundation
import SwiftUI

struct Task: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let type: TaskType
    var isCompleted: Bool
}


