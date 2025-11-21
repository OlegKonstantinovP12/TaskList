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
        $0.register(TaskListTableViewCell.self, forCellReuseIdentifier: TaskList.cellIdentifier)
        $0.dataSource = self
        $0.largeContentTitle = "Test"
        return $0
    }(UITableView(frame: view.frame, style: .plain))
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        title = "Список задач"
        navigationController?.navigationBar.prefersLargeTitles = true
        view.addSubview(tableView)
    }
}

extension TaskListViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        tableData.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        tableData = tableData.sorted(by: { !$0.isComplete  && $1.isComplete })
        let cell = tableView.dequeueReusableCell(withIdentifier: TaskList.cellIdentifier, for: indexPath) as! TaskListTableViewCell
        cell.selectionStyle = .none
        cell.setupCell(item: tableData[indexPath.row])
        
        cell.onToggle = {[weak self] in
            guard let self else { return }
            self.tableData[indexPath.row].isComplete.toggle()
            moveRows(tableView: tableView, indexPath: indexPath)
            tableView.reloadData()
        }
        
        cell.createCell = {[weak self] text in
            guard let text else { return }
            guard let self else { return }
            
            if self.tableData[indexPath.row].task == "" && text != "" {
                self.tableData[indexPath.row].task = text
                self.tableData.insert(TaskList(task: ""), at: indexPath.row + 1)
                print("Сработал .task == '' && text != '' ")
                print(self.tableData)
                tableView.reloadData()
            }
            if self.tableData[indexPath.row].task != text {
                self.tableData[indexPath.row].task = text
                print("Сработал .task != text")
                print(self.tableData)
                tableView.reloadData()
            }
            
            if self.tableData[indexPath.row].task == "" && text == "" {
                print("Сработал .task == '' && text == ''")
                tableView.reloadData()
            }
        }
        return cell
    }

    private func moveRows(tableView: UITableView, indexPath: IndexPath) {
        
        if tableData[indexPath.row].isComplete {
            let oldValue = tableData.remove(at: indexPath.row)
            let position = tableData.filter { $0.isComplete == false }.count
            tableView.deleteRows(at: [indexPath], with: .left)
            tableData.insert(oldValue, at: position)
            tableView.insertRows(at: [indexPath], with: .right)
        } else {
            let oldValue = tableData.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .left)
            tableData.insert(oldValue, at: tableData.count - 1)
            tableView.insertRows(at: [indexPath], with: .right)
        }
        
        
    }
}


