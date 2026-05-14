//
//  ProductCell.swift
//  Medicine
//
//  Created by irna on 25/02/19.
//  Copyright © 2019 irna. All rights reserved.
//

import UIKit

class ProductCell: UITableViewCell {
    
    static let cellId = "ProductCell"

    @IBOutlet weak var labelProduct: UILabel!
    @IBOutlet weak var btnAdd: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configure(product : ProductViewModel) {
        labelProduct.text = product.name
        btnAdd.tag = product.id
        btnAdd.addTarget(self, action: #selector(btnProductRestriction(_:)), for: .touchUpInside)
    }
    
    @objc func btnProductRestriction(_ sender: UIButton){
        print(sender.tag)
    }

}
