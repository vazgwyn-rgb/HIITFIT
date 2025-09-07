//
//  DateExtension.swift
//  HIITFIT
//
//  Created by Gwyn Vaz on 9/5/25.
//

import Foundation

        extension Date {
            func formatted(as format: String) -> String {
                let dateFormatter = DateFormatter()
                dateFormatter.dateFormat = format
                return dateFormatter.string(from: self)
            }
        }
    


