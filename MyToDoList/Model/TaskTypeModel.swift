//
//  TaskTypeModel.swift
//  MyToDoList
//
//  Created by Atharv Dwivedi on 25/08/25.
//

import Foundation
import SwiftUI

enum TaskType: String, CaseIterable, Identifiable {
    case Urgent, Normal, Optional
    var id: Self { self }
    
    var title: String {
        switch self {
        case .Urgent:
            return "Urgent"
        case .Normal:
            return "Normal"
        case .Optional:
            return "Optional"
        }
    }
    
    var color: Color {
        switch self {
        case .Urgent:
            return Color.lightRed
        case .Normal:
            return Color.lightBlue
        case .Optional:
            return Color.lightGreen
        }
    }
}
