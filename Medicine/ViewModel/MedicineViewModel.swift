//
//  MedicineViewModel.swift
//  Medicine
//
//  Created by irna on 26/03/19.
//  Copyright © 2019 irna. All rights reserved.
//

import Foundation

class MedicineListViewModel: NSObject {
    
    private var source = Sources()
    var productViewModel = [ProductViewModel]()
    var typeViewModel = [TypeViewModel]()
    
    init(source: Sources) {
        self.source = source
        super.init()
    }
    
    func getSource(){
        self.source.getDataMedicine { [weak self] (medicine) in
            self?.productViewModel = medicine.products.map({
                return ProductViewModel.init(product: $0)
            })
            
            self?.typeViewModel = medicine.type.map({
                return TypeViewModel.init(type: $0)
            })
            
        }
    }
    
}

struct MedicineViewModel {
    let products: [ProductViewModel]
    let type: [TypeViewModel]
    let restrictions: [[[String: String]]]
}

struct ProductViewModel {
    let id : Int
    let name : String
    
    init(product : Product) {
        self.id = product.id
        self.name = product.name
    }
}

struct TypeViewModel {
    let id : Int
    let name: String
    
    init(type: Type) {
        self.id = type.id
        self.name = type.name
    }
}
