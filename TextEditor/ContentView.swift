//
//  ContentView.swift
//  TextEditor
//
//  Created by Mac on 14/10/25.
//

import SwiftUI

struct ContentView: View {
    
    @State private var bio: String = ""
    var body: some View {
        VStack {
            TextEditor(text: $bio)
                .overlay(content: {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(.clear)
                       // .stroke(Color.black,lineWidth:3)
                })
                .font(.system(size: 14,weight: .semibold))
                .padding(.horizontal)
                .textInputAutocapitalization(.never)
                .scrollContentBackground(.hidden)
                .background(.gray)
                .foregroundStyle(.white)

                .frame(height: 150)
                .clipShape(RoundedRectangle(cornerRadius: 8))
        }
        .padding()
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
