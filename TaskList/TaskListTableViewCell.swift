//
//  TaskListTableViewCell.swift
//  M2Homework7
//
//  Created by Oleg Konstantinov on 19.11.2025.
//

import UIKit


class TaskListTableViewCell: UITableViewCell {
    
    var onToggle: (()-> Void)?
    var createEmptyCell: (()->Void)?
    var createCell: ((String?)->Void)?
    

    
    private lazy var buttonCell: UIButton = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        return $0
    }(UIButton(primaryAction: UIAction(handler: { _ in
        self.onToggle?()
       
    })))
    
    private var textFieldCell: UITextField = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.placeholder = ""
        
        return $0
    }(UITextField())
    
    private lazy var customView: UIView = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        return $0
    }(UIView())

    func setupCell(item: TaskList) {
        
        updateCell(isComplete: item.isComplete)
        textFieldCell.text = item.task
        contentView.addSubview(customView)
        
        customView.addSubview(buttonCell)
        customView.addSubview(textFieldCell)
        setupConstraints()
    }
    
  
    
    private func updateCell(isComplete: Bool) {
        let image = isComplete ? "inset.filled.circle" : "circle"
        let color = isComplete ? UIColor.red : UIColor.gray
        let textColor = isComplete ? UIColor.gray : UIColor.black
        buttonCell.setImage(UIImage(systemName: image), for: .normal)
        buttonCell.tintColor = color
        textFieldCell.textColor = textColor
    }
    
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style.self, reuseIdentifier: reuseIdentifier)
        textFieldCell.delegate = self
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension TaskListTableViewCell {
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            customView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            customView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 5),
            customView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -5),
            customView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -5),
            
           
            buttonCell.widthAnchor.constraint(equalTo: buttonCell.heightAnchor, multiplier: 1),
            buttonCell.leadingAnchor.constraint(equalTo: customView.leadingAnchor, constant: 0),
            buttonCell.topAnchor.constraint(equalTo: customView.topAnchor, constant: 0),
            buttonCell.bottomAnchor.constraint(equalTo: customView.bottomAnchor, constant: 0),
            
            
            textFieldCell.leadingAnchor.constraint(equalTo: buttonCell.trailingAnchor, constant: 5),
            textFieldCell.topAnchor.constraint(equalTo: customView.topAnchor, constant: 0),
            textFieldCell.trailingAnchor.constraint(equalTo: customView.trailingAnchor, constant: 0),
            textFieldCell.bottomAnchor.constraint(equalTo: customView.bottomAnchor, constant: 0)
            
        ])
    }
}

extension TaskListTableViewCell: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        createCell?(textField.text)
        textFieldCell.resignFirstResponder()
        return true
    }

}
