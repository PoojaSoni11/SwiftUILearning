//
//  ContentView.swift
//  SwiftUIApp
//
//  Created by Pooja Soni on 11/09/25.
//

import SwiftUI

struct ContentView: View {
    @State private var userName: String = String()
    @State private var passwrod: String = String()
    
    @State private var isOn: Bool = false
    @ObservedObject private var user: User = User()
    var body: some View {
        NavigationView {
            VStack {
                Text("iOS Sample Project").font(.largeTitle).foregroundColor(isOn ? .blue : .gray)
                
                //@ObservableIbject , @Publisher @ObservedObj'[0gect
                Text("My name is \(user.name)").font(.subheadline)
                TextField("UserName", text: $user.name).padding().background(.gray).cornerRadius(4.0)
                SecureField("Password", text: $passwrod).padding().background(.gray).cornerRadius(4.0)
                
                //@Binding -  to read and write the data between the parent and child
                ToggleChildView(isOn: $isOn).padding()
                NavigationLink(destination: ListSampleView(), label: {
                    Text("Demo To List Page")
                        .foregroundColor(.secondary)
                })
                
                NavigationLink(destination: LazyVstack(), label:{
                    Text("Demo To Lazy List")
                        .foregroundColor(.secondary)
                })
                Spacer()
            }.padding()
        }.environmentObject(user)
    }
}

#Preview {
    ContentView()
}
