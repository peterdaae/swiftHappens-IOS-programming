//
//  APITesterViewModel.swift
//  SwiftHappens
//
//  Created by Peter Daae on 07/09/2026.
//

import Foundation
import Observation

//Observable betyr at denne klassen kommuniserer med @State i APITesterView (husk import)
@Observable
class APITesterViewModel {
    
    var urlText: String = ""
    var responseText: String = ""
    var isLoading: Bool = false
    
    private let api = API()
    
    //Async function task depending on task, returns when ready or returns when response
    func fetchData() async {
        
        //loading
        isLoading = true
        
        print("✅ fetchData initialized...")
        
        do {
            responseText = try await api.fetchData(from: urlText)
        } catch {
            print("❌ Something went wrong: ", error)
            responseText = "Something went wrong: \(error.localizedDescription)" //describes the error message
        }
        
        
        isLoading = false
    }
    
}
