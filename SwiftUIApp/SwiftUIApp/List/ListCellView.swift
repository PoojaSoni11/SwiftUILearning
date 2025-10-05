//
//  ListCellView.swift
//  SwiftUIApp
//
//  Created by Pooja Soni on 15/09/25.
//

import SwiftUI

struct ListCellView: View {
    var landMark: Landmark
    var body: some View {
        HStack {
            Image(landMark.photo).resizable().frame(width: 50, height: 50, alignment: .center)
            Text(landMark.name)
            Spacer()
        }
    }
}

#Preview {
    ListCellView(landMark: Landmark(landmarkId: 1, name: "test", photo: "goi", description: "test"))
}
