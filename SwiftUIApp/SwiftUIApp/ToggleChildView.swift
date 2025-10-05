//
//  ToggleChildView.swift
//  SwiftUIApp
//
//  Created by Pooja Soni on 14/09/25.
//

import SwiftUI

struct ToggleChildView: View {
    @Binding var isOn: Bool
    
    var body: some View {
        VStack {
            Toggle(isOn: $isOn, label: {
                Text("is Watching")
            }).fixedSize()
        }
    }
}

#Preview {
    ToggleChildView(isOn: .constant(false))
}
