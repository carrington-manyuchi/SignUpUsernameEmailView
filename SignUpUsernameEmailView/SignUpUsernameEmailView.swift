//
//  ContentView.swift
//  SignUpUsernameEmailView
//
//  Created by Manyuchi, Carrington C on 2025/12/10.
//

import SwiftUI

struct SignUpUsernameEmailView: View {
    @StateObject private var viewModel = SignUpViewModel()
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 10) {
                Text("Username")
                    .font(.system(size: 16, weight: .semibold))
                
                TextField("Username", text: $viewModel.username)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                    .textFieldStyle(.roundedBorder)
                    .padding(.bottom)
                
                Text("Email")
                    .font(.system(size: 16, weight: .semibold))
                
                TextField("Email", text: $viewModel.email)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                    .textFieldStyle(.roundedBorder)
                    .padding(.bottom)
               
                    Button {
                        viewModel.validate()
                    } label: {
                        Text("Next")
                            .foregroundStyle(.white)
                            .padding(.horizontal)
                            .padding(.vertical, 12)
                            .frame(maxWidth: .infinity)
                            .background(.blue)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                    .padding(.top, 25)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .navigationDestination(isPresented: $viewModel.showNextPage) {
                SignUpPasswordView(viewModel: viewModel)
            }
            .alert(viewModel.alertTitle, isPresented: $viewModel.showAlertInUsernameEmailView) {
                Button("Ok") {
                            
                }
            } message: {
                Text(viewModel.alertMessage)
            }

        }
    }
}

#Preview {
    SignUpUsernameEmailView()
}
