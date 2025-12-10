//
//  SignUpPasswordView.swift
//  SignUpUsernameEmailView
//
//  Created by Manyuchi, Carrington C on 2025/12/10.
//

import SwiftUI

struct SignUpPasswordView: View {
    @ObservedObject var viewModel: SignUpViewModel
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Username")
                .font(.system(size: 16, weight: .semibold))
            
            Text(viewModel.username)
                .font(.system(size: 16, weight: .regular))
                .padding(.bottom)
            
            Text("Email")
                .font(.system(size: 16, weight: .semibold))
            
            Text(viewModel.email)
                .font(.system(size: 16, weight: .regular))
                .padding(.bottom)
            
            Text("Password")
                .font(.system(size: 16, weight: .semibold))
            
            SecureField("Password", text: $viewModel.password)
                .textFieldStyle(.roundedBorder)
                .padding(.bottom)
                .padding(.bottom)
            
            Text("Confirm Password")
                .font(.system(size: 16, weight: .semibold))
            
            SecureField("Confirm Password", text: $viewModel.confirmPassword)
                .textFieldStyle(.roundedBorder)
                .padding(.bottom)
                .padding(.bottom)
            
            Button {
                viewModel.confirmSignUp()
            } label: {
                Text("Complete")
                    .foregroundStyle(.white)
                    .font(.system(size: 16, weight: .semibold))
                    .frame(minHeight: 40)
                    .frame(maxWidth: .infinity)
            }
            .background(.blue)
            .clipShape(RoundedRectangle(cornerRadius: 6))
            .padding(.top)
        }
        .padding()
        .alert(viewModel.alertTitle, isPresented: $viewModel.showAlertInPasswordView) {
            Button("OK") {
                viewModel.handlePasswordViewAlert()
            }
        } message: {
            Text(viewModel.alertMessage)
        }
    }
}

#Preview {
    SignUpPasswordView(viewModel: SignUpViewModel())
}
