//
//  LazyVstack.swift
//  SwiftUIApp
//
//  Created by Pooja Soni on 17/09/25.
//

import SwiftUI

struct LazyVstack: View {
    @State var list: [String]  = []
    var body: some View {
        ScrollView {
            LazyVStack {
                ForEach(1..<1000) { index in
                    Text("Item \(index)")
                    Spacer()
                }
            }.padding()
        }
    }
}

#Preview {
    LazyVstack()
}
