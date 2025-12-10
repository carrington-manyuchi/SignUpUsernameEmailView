//
//  SignUpUsernameEmailViewModel.swift
//  SignUpUsernameEmailView
//
//  Created by Manyuchi, Carrington C on 2025/12/10.
//

import SwiftUI

class SignUpViewModel: ObservableObject {
    @Published var username: String = ""
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var confirmPassword: String = ""

    @Published var alertTitle: String = ""
    @Published var alertMessage: String = ""
    @Published var showAlertInUsernameEmailView: Bool = false
    @Published var showAlertInPasswordView: Bool = false
    @Published var showNextPage: Bool = false
    
    func handlePasswordViewAlert() {
        if password == confirmPassword {
            showNextPage = false
        } else {
            showAlertInPasswordView = false
        }
    }
    
    func confirmSignUp() {
        if password == confirmPassword {
            alertTitle = "Success"
            alertMessage = "Please check your email for the activation link."
        } else {
            alertTitle = "Password Mismatch!"
            alertMessage = "Your passwords do not match."
            password = ""
            confirmPassword = ""
        }
        showAlertInPasswordView = true
    }
    
    func validate() {
        guard validateEmail() && validateUsername() else { return }
        showNextPage = true
    }
    
    private func validateUsername() -> Bool {
        guard !username.isEmpty else {
            alertTitle = "Username Required"
            alertMessage = "Please enter a username."
            showAlertInUsernameEmailView = true
            return false
        }
        return true
    }
    
    private func validateEmail() -> Bool {
        guard !email.isEmpty else {
            alertTitle = "Email Required"
            alertMessage = "Please enter an email."
            showAlertInUsernameEmailView = true
            return false
        }
        return true
    }
}
