//
//  ContentView.swift
//  CatFacts
//
//  Created by Nia Mitchell on 4/27/26.
//

import SwiftUI



struct ListView: View {
    @State private var catVM = CatViewModel()
    @State private var sheetIsPresented = false

    
    var body: some View {
        NavigationStack {
            ZStack{
                List(catVM.catbreeds){ cat in
                    NavigationLink{
                        Detailview(catbreeds:cat)
                    }label:{
                        Text(cat.breed)
                            .font(.title2)
                    }
                    .task {
                        await (catVM.loadNextIfNeeded(catbreed: cat))
                    }
                    
                }
                .listStyle(.plain)
                .navigationTitle("Cat Breeds")
                .toolbar{
                    ToolbarItem(placement: .topBarTrailing) {
                        Button{
                            sheetIsPresented.toggle()
                        } label: {
                            Text("🐈")
                            Image(systemName: "lightbulb.fill")
                        }
                        .buttonStyle(.bordered)
                    }
                    ToolbarItemGroup(placement: .bottomBar){
                        
                        Button("Load all", systemImage: "trash.and.arrow.down.fill"){
                            Task {
                                await catVM.loadAll()
                            }
                        }
                        
                        HStack{
                            Spacer()
                            
                            Text("\(catVM.catbreeds.count) of \(catVM.total) breeds")
                            
                            Spacer()
                        }
                    }
                }
                if catVM.isLoading{
                    ProgressView()
                        .scaleEffect(4)
                        .tint(.red)
                }
            }
        }
        .task{
            await catVM.getdata()
        }
        .sheet(isPresented: $sheetIsPresented ) {
            FactView()
                .presentationDetents([.medium])
                .presentationBackground(Color(.systemBackground))
        }
    }
}

#Preview {
    ListView()
}
