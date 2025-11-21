//
//  TaskList.swift
//  M2Homework7
//
//  Created by Oleg Konstantinov on 19.11.2025.
//

import Foundation

struct TaskList: Equatable {
    var task: String
    var isComplete: Bool = false
    static let cellIdentifier = "cell"
    static func mockData() -> [TaskList] {
        [
            TaskList(task: "Завершено", isComplete: true),
            TaskList(task: "Не завершено"),
            TaskList(task: "1"),
            TaskList(task: "2"),
            TaskList(task: "3"),
            TaskList(task: "4"),
            TaskList(task: "")
        ]
    }
}

