//
//  APITesterView.swift
//  SwiftHappens
//
//  Created by Peter Daae on 07/09/2026.
//

import SwiftUI

struct APITesterView: View {
    
    @State private var viewModel = APITesterViewModel()
    
    var body: some View {
        
    
        Form{
            Section("Request"){
                //Binding<String> read and store in state also write back -> state viewModel -> APITesterViewModel
                TextField("Input URL", text: $viewModel.urlText)
                    //toLowerCase()
                    .textInputAutocapitalization(.never)
                    //disable autocorrect
                    .autocorrectionDisabled(true)
                    //keyboard type VIKTIG
                    .keyboardType(.URL)
                
                Button{
                    // Thread for async function
                    Task {
                        await viewModel.fetchData()
                    }
                } label: {
                    if viewModel.isLoading {
                        HStack {
                            ProgressView()
                            Text("Fetching data...")
                        }
                    }
                    else {
                        Text("Send Request")
                    }
                }
                //if viewModel.isLoading not possible to spam button == true
                .disabled(viewModel.isLoading)
            }
            Section("Response"){
                TextEditor(text: $viewModel.responseText)
                    .font(.system(.footnote, design: .monospaced)) //spacing and font design for response
                    .frame(height: 500)
            }
        }
        .navigationTitle("API Tester")
    }
}


#Preview {
    NavigationStack{
        APITesterView()
    }
}
