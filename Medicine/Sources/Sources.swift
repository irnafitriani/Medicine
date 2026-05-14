//
//  Sources.swift
//  Medicine
//
//  Created by irna on 26/03/19.
//  Copyright © 2019 irna. All rights reserved.
//

import Foundation

class Sources {
    func getDataMedicine(completion :@escaping (Medicine) -> ()) {
        if let path = Bundle.main.path(forResource: "medicine", ofType: "json") {
            do {
                let data = try Data(contentsOf: URL(fileURLWithPath: path), options: .mappedIfSafe)
                let jsonResult = try JSONDecoder().decode(Medicine.self, from: data)
                print(jsonResult)
                
                completion(jsonResult)
                
            }catch{
                print("Error Reading Data")
            }
        }
    }
}
