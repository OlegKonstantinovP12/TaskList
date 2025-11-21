//
//  TaskListViewController.swift
//  M2Homework7
//
//  Created by Oleg Konstantinov on 19.11.2025.
//

import UIKit

class TaskListViewController: UIViewController {
    
    private var tableData = TaskList.mockData()

    private lazy var tableView: UITableView = {
        $0.register(TaskListTableViewCell.self, forCellReuseIdentifier: "cell")
        $0.dataSource = self
        return $0
    }(UITableView(frame: view.frame, style: .grouped))
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        view.addSubview(tableView)
    }


}
extension TaskListViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        tableData.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as? TaskListTableViewCell {
            cell.setupCell(item: tableData[indexPath.row])
            cell.selectionStyle = .none
            
            cell.onToggle = { [weak self] in
                guard let self else { return }
                self.tableData[indexPath.row].isComplete.toggle()
                cell.setupTasks(item: tableData[indexPath.row])
                print(tableData)
            }
            return cell
        }
        
        return UITableViewCell()
    }
    
    
}


