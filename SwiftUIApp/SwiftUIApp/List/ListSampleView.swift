//
//  ListSampleView.swift
//  SwiftUIApp
//
//  Created by Pooja Soni on 15/09/25.
//

import SwiftUI

struct ListSampleView: View {
    let cities: [City] = BundleDecoder.decodeLandMark()
    var body: some View {
        List {
            ForEach(cities,id: \.cityId) { city in
                Section(header: Text(city.name).font(.headline)) {
                    ForEach(city.landmarks, id: \.landmarkId) { landMark in
                        
                        NavigationLink( destination: ListDetailView(landMark: landMark)) {
                            //cell will be inside the block
                            ListCellView(landMark: landMark)
                        }
                    }
                }
            }
        }.navigationBarTitle("Landmark")
    }
}

#Preview {
    ListSampleView()
}
