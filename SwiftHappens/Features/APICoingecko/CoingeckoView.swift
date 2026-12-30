//
//  CoingeckoView.swift
//  SwiftHappens
//
//  Created by Peter Daae on 08/09/2026.
//

import SwiftUI

struct CoingeckoView: View {
    
    @State private var viewModel = CoingeckoViewModel()
    
    var body: some View {
        Form {
            Button{
                Task {
                    await viewModel.fetchCoin()
                }
            } label: {
                if viewModel.isLoading {
                    HStack {
                        ProgressView()
                        Text("Fetching data...")
                    }
                }
                else {
                    Text("Fetch Coin")
                        .font(.title)
                }
            }
            .disabled(viewModel.isLoading)
            
            if let coin = viewModel.coin {
                Section(coin.name) {
                    LabeledContent("Symbol", value: coin.symbol.uppercased())
                    if let price = coin.market_data.current_price["usd"] {
                        LabeledContent("Price (USD)") {
                            Text(price, format: .currency(code: "USD"))
                        }
                    }
                    if let price = coin.market_data.current_price["nok"] {
                        LabeledContent("Price (NOK)") {
                            Text(price, format: .currency(code: "NOK"))
                        }
                    }
                }
            }
            
            if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
                    .foregroundStyle(.red)
            }
            
        
        }
        .navigationTitle("Bitcoin")
    
    }
}

#Preview {
    CoingeckoView()
}
