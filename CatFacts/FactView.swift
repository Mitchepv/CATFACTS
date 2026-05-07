//
//  FactView.swift
//  CatFacts
//
//  Created by Nia Mitchell on 4/27/26.
//

import SwiftUI


struct FactView: View {
    @State private  var factVM  = CatFactViewModel()
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack {
            Text("🐈 Cat Fact:")
                .font(Font.system(size:42))
                .bold()
            
            Text(factVM.fact)
                .font(.title2)
            
            Button("Dismiss"){
                dismiss()
            }
            .buttonStyle(.glassProminent)
            .font(.title2)
        
        }
        .padding()
        .task{
            await factVM.getdata()
        }
    }
}

#Preview {
    FactView()
}
