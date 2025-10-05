//
//  TabBarView.swift
//  SwiftUIApp
//
//  Created by Pooja Soni on 15/09/25.
//

import SwiftUI

struct TabBarView: View {
    @State var dafaultSelection = 0
    var body: some View {
        TabView(selection: $dafaultSelection) {
            ListSampleView()
                .tabItem {
                    Text("Home")
                    Image(systemName: "house")
                }
            
            ListSampleView()
                .tabItem {
                    Text("Search")
                    Image(systemName: "magnifyingglass")
                }
            
            ListSampleView()
                .tabItem {
                    Text("Play")
                    Image(systemName: "play")
                }
            
        }
    }
}

#Preview {
    TabBarView()
}
