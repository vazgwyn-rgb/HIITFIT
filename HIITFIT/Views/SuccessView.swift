//
//  SuccessView.swift
//  HIITFIT
//
//  Created by Gwyn Vaz on 9/7/25.
//

import SwiftUI

struct SuccessView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var selectedTab: Int
    
    var body: some View {
        
        ZStack {
            VStack {
                Spacer()
                Image(systemName: "hand.raised.fill")
                    .resizable()
                    .frame(width: 100, height: 125)
                    .foregroundColor(.purple)
                    .padding(.bottom)
                
                Text("High Five!")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("Good job completing all four exercises!")
                Text("Remember tomorrow is another day.")
                Text("So eat well and get some rest.")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
                
                Spacer()
            }
            VStack {
                Spacer()
                Button("Continue") {
                    selectedTab = 9
                    dismiss()
                }
                .padding(.bottom)
            }
        }
        .presentationDetents([.medium, .large])
    }
}

#Preview {
    SuccessView(selectedTab: .constant(3))
}
