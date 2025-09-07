//
//  HistoryStore.swift
//  HIITFIT
//
//  Created by Gwyn Vaz on 9/5/25.
//

import SwiftUI
import Foundation

struct ExerciseDay: Identifiable {
    var id = UUID()
    var date: Date
    var exercises: [String] = []
}

struct HistoryStore {
    var exerciseDays: [ExerciseDay] = []
    
    init() {
        #if DEBUG
        createDevData()
        #endif
    }
    
                
               
            
        }
    




