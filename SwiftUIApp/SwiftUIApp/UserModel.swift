//
//  UserModel.swift
//  SwiftUIApp
//
//  Created by Pooja Soni on 14/09/25.
//

import Foundation

class User : ObservableObject { //Published we can defined nly with ObservableObject
    //@Published :A type alias for the Combine framework’s type that publishes a property marked with an attribute.
    @Published var name: String = "Pooja"
}
