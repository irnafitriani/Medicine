//
//  MedicineTypeCell.swift
//  Medicine
//
//  Created by irna on 25/02/19.
//  Copyright © 2019 irna. All rights reserved.
//

import UIKit

class MedicineTypeCell: UITableViewCell {
    
    static let cellId = "MedicineTypeCell"
    @IBOutlet weak var stackView: UIStackView!
    
    var viewModel: MedicineViewModel! {
        didSet {
            viewModel.type.forEach { (type) in
                let button = UIButton()
                button.titleLabel?.font = UIFont.systemFont(ofSize: 12)
                button.setTitle(type.name, for: .normal)
                button.setTitleColor(UIColor.blue, for: .normal)
                button.setTitleColor(UIColor.lightGray, for: .disabled)
                button.tag = type.id
            }
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        stackView.distribution = .equalSpacing
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func removeSubviews(){
        stackView.arrangedSubviews.forEach { view in
            view.removeFromSuperview()
        }
    }
    
    func configure(types : [TypeViewModel]){
        removeSubviews()
        types.forEach {type in
            let button = UIButton()
            button.titleLabel?.font = UIFont.systemFont(ofSize: 12)
            button.setTitle(type.name, for: .normal)
            button.setTitleColor(UIColor.blue, for: .normal)
            button.setTitleColor(UIColor.lightGray, for: .disabled)
            button.tag = type.id
            stackView.addArrangedSubview(button)
        }
    }
    
    @objc func btnTypeRestriction(_ sender: UIButton){
        print(sender.tag)
    }
}
