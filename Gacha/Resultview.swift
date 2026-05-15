//
//  Resultview.swift
//  Gacha
//
//  Created by Iroha Takeuchi on 08/05/2026.
//

import SwiftUI

struct Resultview: View {
    @Environment(\.dismiss) var dismiss
    @State var backGroundImageName: String = "bgRed"
    @State var characterImageName: String = "iPhone"
    @State var star: String = "⭐️⭐️"
    var body: some View {
        ZStack {
            Image(backGroundImageName)
                .resizable()
                .ignoresSafeArea()
            Image(characterImageName)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 350, height: 350)
                .offset(x: 0, y: -50)
            VStack{
                HStack{
                    Button("閉じる"){
                        dismiss()
                    }
                    .padding(40)
                    .foregroundColor(.white)
                    .fontWeight(.bold)
                    .font(.title)
                    Spacer()
                    
                }
                Spacer()
                Text(star)
                    .font(.largeTitle)
                    .padding(.bottom, 50)
                
            }
        }
        .onAppear{
            let number = Int.random(in:0..<9)
            switch number {
            case 9:
                backGroundImageName = "bgBlue"
                characterImageName = "IoTMesh"
                star = "⭐️⭐️⭐️⭐️⭐️"
            case 8:
                backGroundImageName = "bgGreen"
                characterImageName = "camera"
                star = "⭐️⭐️⭐️⭐️"
            case 0..<7:
                backGroundImageName = "bgRed"
                characterImageName = "iphone"
                star = "⭐️⭐️"
            default :
                backGroundImageName = ""
                characterImageName = ""
                star = ""
            }
        }
    }
}

#Preview {
    Resultview()
}
