//
//  WelcomeView.swift
//  HIITFIT
//
//  Created by Gwyn Vaz on 9/4/25.
//

import SwiftUI

struct WelcomeView: View {
    @Binding var selectedTab: Int
    @State private var showHistory = false
    
    var body: some View {
        ZStack {
            VStack {
                
                HeaderView(selectedTab: $selectedTab, titleText: "Welcome")
                Spacer()
            }
            
           // VStack{
                Spacer()
                VStack {
                    Image("step-up")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 240.0, height: 240.0)
                        .clipShape(/*@START_MENU_TOKEN@*/Circle()/*@END_MENU_TOKEN@*/)
                        .padding(.bottom)
                    
                    VStack(alignment: .center) {
                        Text("Get fit")
                            .font(.largeTitle)
                            .multilineTextAlignment(.center)
                        
                        Text("with high intensity interval training")
                            .font(.headline)
                            .multilineTextAlignment(.center)
                        
                        Button(action: {
                            selectedTab = 0
                        }) {
                            HStack {
                                Text("Get Started")
                                Image(systemName: "arrow.right.circle")
                            }
                        }
                        .font(.title2)
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.gray, lineWidth: 2)
                        )
                    }
                   // Spacer()
                }
                
                VStack {
                    Spacer()
                    Button("History") {
                        showHistory.toggle()
                    }
                    .sheet(isPresented: $showHistory) {
                        HistoryView(showHistory: $showHistory)
                    }
                    .padding(.bottom)
                    
                }
            }
        }
        
    }


#Preview {
    WelcomeView(selectedTab: .constant(9))
}
