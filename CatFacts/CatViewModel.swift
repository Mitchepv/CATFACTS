//
//  CatViewModel.swift
//  CatFacts
//
//  Created by Nia Mitchell on 4/27/26.
//

import Foundation
import SwiftData
@Observable
@MainActor


class CatViewModel {
    var urlString = "https://catfact.ninja/breeds"
    var catbreeds : [CatBreed] = []
    var total = 0
    var isLoading = false

    struct Results: Codable {
        var next_page_url: String?
        var data : [CatBreed]
        var total: Int
    }
    
    func getdata() async{
        guard urlString != ""    else  { return }
        guard !isLoading else { return }
                
        isLoading = true
        print(" 🕸️ we are accessinf url: \(urlString)")
        
        guard let url = URL(string:urlString) else {
            print(" 😡 Error: Could not create urlString from \(urlString) to url")
            isLoading = false
            return
        }
        do {
            let (data,_) = try await URLSession.shared.data(from: url)
            do{
                let result  = try JSONDecoder().decode (Results.self,from:data)
                print("😎 JSON Decoded \(result.data.count) breed downloaded ")
                catbreeds += result.data
                total = result.total
                isLoading = false
                urlString = result .next_page_url ?? ""
            } catch {
                isLoading = false
                print(" 😡 JSON Error: could not properly decode JSON from \(urlString), \(error.localizedDescription)")
            }
        }catch {
            isLoading = false
            print("  😡 Error: could not access data from  \(urlString)")
        }
        
    }
    
    func loadNextIfNeeded(catbreed: CatBreed)  async {
        guard let lastBreed = catbreeds.last else { return }
        print("*** Time to get more data ***")
        await getdata()
    }
    
    func loadAll() async {
        guard urlString != "" else { return }
        await  getdata()
        await loadAll()
    }
    
    
}
