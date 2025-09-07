//
//  HistoryView.swift
//  HIITFIT
//
//  Created by Gwyn Vaz on 9/5/25.
//

import SwiftUI

struct HistoryView: View {
    @Binding var showHistory: Bool
    
    let history = HistoryStore()
    var body: some View {
        ZStack(alignment: .topTrailing) {
            Button(action: { showHistory.toggle()}) {
                Image(systemName: "xmark.circle")
                    .padding()
            }
            VStack {
                Text("History")
                    .font(.title)
                    .padding()
                
                Form {
                    ForEach(history.exerciseDays) { day in
                        Section(
                            header: Text(day.date.formatted(as: "MMM d"))
                                .font(.headline)
                        ) {
                            ForEach(day.exercises, id: \.self) { exercise in
                                Text(exercise)
                            }
                        }
                    }
                }
            }
        }
    }
}
    #Preview {
        HistoryView(showHistory: .constant(true))
    }

