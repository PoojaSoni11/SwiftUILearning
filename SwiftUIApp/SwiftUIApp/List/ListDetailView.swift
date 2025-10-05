//
//  ListDetailView.swift
//  SwiftUIApp
//
//  Created by Pooja Soni on 15/09/25.
//

import SwiftUI

struct ListDetailView: View {
    var landMark: Landmark
    var body: some View {
        VStack {
            Image(landMark.photo).resizable().scaledToFit()
            Text(landMark.description)
            Spacer()
        }.navigationBarTitle(Text(landMark.name),displayMode: .inline)
    }
}

#Preview {
    ListDetailView(landMark: Landmark(landmarkId: 1, name: "test", photo: "goi", description: "test"))
}
