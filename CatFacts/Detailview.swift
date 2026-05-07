//
//  Detailview.swift
//  CatFacts
//
//  Created by Nia Mitchell on 4/27/26.
//

import SwiftUI
import SwiftData

struct Detailview: View {
   let catbreeds : CatBreed

    var body: some View {
        NavigationStack {
            
            Divider()
            
            VStack{
                
                Divider()
                
                LabeledContent("Country:",value: catbreeds.country)
                
                LabeledContent("Origin:", value:catbreeds.origin)
                
                LabeledContent("Coat:" ,value:catbreeds.coat)
                
                LabeledContent("Pattern:", value:catbreeds.pattern)
                
                Spacer()
                
                AsyncImage(url: URL(string:ImageURL.breedImages[catbreeds.breed] ?? "")){ phase in
                    if let image = phase.image {
                        image
                            .resizable()
                            .scaledToFit()
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                            .shadow(radius:16)
                        
                    } else if phase.error != nil {
                        
                        Image(systemName:"rectangle.slash")
                            .resizable()
                            .scaledToFit()
                            .frame(height:200)
                            .foregroundStyle(.secondary)
                            .fontWeight(.thin)
                        
                        Text("Image Not Available")
                            .bold()
                            .font(.title2)
                        
                    } else {
                        ProgressView()
                            .scaleEffect(4)
                            .tint(.red)
                    }
                    
                    Spacer()
                }
                .bold()
                .font(.title2)
                .padding()
                .navigationTitle(catbreeds.breed)
            }
        }
    }
}

#Preview {
    NavigationStack{
        Detailview(catbreeds: CatBreed(breed: "Burmese",country: "Burma & Thailand",origin: "Natural",coat: "Short", pattern: "Solid"))
    }
}
