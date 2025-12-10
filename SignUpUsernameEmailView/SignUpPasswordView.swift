//
//  SignUpPasswordView.swift
//  SignUpUsernameEmailView
//
//  Created by Manyuchi, Carrington C on 2025/12/10.
//

import SwiftUI

struct SignUpPasswordView: View {
    let username: String
    let email: String
   @State private var password: String = ""
    @State private var confirmPassword: String = ""
    @State private var showAlert: Bool = false
    @State private var alertTitle: String = ""
    @State private var alertMessage: String = ""
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("username")
                .font(.system(size: 16, weight: .semibold))
            
            Text(username)
                .font(.system(size: 16, weight: .regular))
                .padding(.bottom)
            
            Text("email")
                .font(.system(size: 16, weight: .semibold))
            
            Text(email)
                .font(.system(size: 16, weight: .regular))
                .padding(.bottom)

            
            Text("password")
            SecureField("Password", text: $password)
                .padding(.bottom)

            
            
        }
    }
}

#Preview {
    SignUpPasswordView(username: "a", email: "a")
}
