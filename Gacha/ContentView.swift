//
//  ContentView.swift
//  Gacha
//
//  Created by Iroha Takeuchi on 08/05/2026.
//

import SwiftUI

struct ContentView: View {
    @State var showSheet = false
    var body: some View {
        ZStack {
            Image("gacha")
                .resizable()
                .ignoresSafeArea()
            Button{
                showSheet = true
            } label: {
                Image("Presentbox")
                    .resizable()
                    .scaledToFit()
            }
        }
        .fullScreenCover(isPresented: $showSheet) {
            Resultview()
        }
            
        }
    }

#Preview {
    ContentView()
}
