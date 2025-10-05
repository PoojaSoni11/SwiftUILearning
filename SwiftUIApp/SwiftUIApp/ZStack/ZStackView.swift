//
//  ZStackView.swift
//  SwiftUIApp
//
//  Created by Pooja Soni on 22/09/25.
//

import SwiftUI

struct ZStackView: View {
    var body: some View {
        ZStack {
            Circle().fill(.green)
            Circle().stroke(Color.orange, lineWidth: 5)
            Circle().fill(.yellow).padding()
            Circle().fill(.blue).padding().padding()
            Text("Hello World").font(.largeTitle)
        }.padding()
    }
}

#Preview {
    ZStackView()
}
