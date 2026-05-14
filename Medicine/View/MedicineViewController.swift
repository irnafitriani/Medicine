//
//  ViewController.swift
//  Medicine
//
//  Created by irna on 26/03/19.
//  Copyright © 2019 irna. All rights reserved.
//

import UIKit

class MedicineViewController: UIViewController {
    @IBOutlet weak var tableView: UITableView!
    
    var medicineListViewModel : MedicineListViewModel!
    var source : Sources!
    var productViewModels = [ProductViewModel]()
    var typeViewModels = [TypeViewModel]()

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view, typically from a nib.
        source = Sources()
        medicineListViewModel = MedicineListViewModel(source: source)
        medicineListViewModel.getSource()
        tableView.reloadData()
    }

    @IBAction func btnResetTapped(_ sender: Any) {
    }
    
}

extension MedicineViewController : UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch section {
        case 0:
            return 1
        case 1:
            return medicineListViewModel.productViewModel.count
        default:
            return 0
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.section {
        case 0:
            let cell = tableView.dequeueReusableCell(withIdentifier: MedicineTypeCell.cellId, for: indexPath) as! MedicineTypeCell
            
            cell.configure(types: medicineListViewModel.typeViewModel)
            
            return cell
        case 1:
            let cell = tableView.dequeueReusableCell(withIdentifier: ProductCell.cellId, for: indexPath) as! ProductCell
            let product = medicineListViewModel.productViewModel[indexPath.row]
            
            cell.configure(product: product)
            
            return cell
        default:
            return UITableViewCell()
        }
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 2
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        switch section {
        case 0:
            return "TYPE"
        case 1:
            return "PRODUCTS"
        default:
            return ""
        }
    }
}

