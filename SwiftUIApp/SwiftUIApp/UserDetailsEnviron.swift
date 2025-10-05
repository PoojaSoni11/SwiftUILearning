//
//  UserDetailsEnviron.swift
//  SwiftUIApp
//
//  Created by Pooja Soni on 14/09/25.
//

import SwiftUI

struct UserDetailsEnviron: View {
    @EnvironmentObject var user: User
    var body: some View {
        Text("Here is the User Name ::: \(user.name)")
    }
}

#Preview {
    UserDetailsEnviron()
        .environmentObject(User())
}
