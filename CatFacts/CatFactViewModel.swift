//
//  CatFactViewModel.swift
//  CatFacts
//
//  Created by Nia Mitchell on 4/27/26.
//

import Foundation
@Observable
@MainActor


class CatFactViewModel{
    
    var urlString = "https://catfact.ninja/facts"
    var fact = ""
    var isLoading = false
    
    struct data: Codable {
        var facts = ""
        var length = 0
        
    }
    
    struct Result: Codable {
        let fact: String
        var current_page: Int
        var data : [CatBreed]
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
                let result  = try JSONDecoder().decode (Result.self,from:data)
                print("😎 JSON Decoded Facts \(result.fact)")
                self.fact=result.fact
                isLoading = false
               
            } catch {
                isLoading = false
                print(" 😡 JSON Error: could not properly decode JSON from \(urlString), \(error.localizedDescription)")
            }
        }catch {
            isLoading = false
            print("  😡 Error: could not access data from  \(urlString)")
        }
        
    }
    
}
