import SwiftUI

struct SignUpView: View {
    @State private var name: String = ""
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var confirmPassword: String = ""
    @State private var isSignedUp: Bool = false

    @AppStorage("hasAccount") private var hasAccount: Bool = false
    @AppStorage("isLoggedIn") private var isLoggedIn: Bool = false

    
    private var emailError: String? {
        if !email.isEmpty && !email.contains("@") {
            return "이메일 형식이 올바르지 않습니다."
        }
        return nil
    }

    private var passwordError: String? {
        if !password.isEmpty && password.count < 4 {
            return "비밀번호는 최소 4자리 이상이어야 합니다."
        }
        return nil
    }

    private var confirmError: String? {
        if !confirmPassword.isEmpty && password != confirmPassword {
            return "비밀번호가 일치하지 않습니다."
        }
        return nil
    }

    var body: some View {
        if isSignedUp {
            MainView()
        } else {
            VStack(alignment: .leading, spacing: 20) {
                Spacer().frame(height: 70)

                Text("Sign Up")
                    .font(.custom("Chalkboard SE", size: 45))
                    .foregroundColor(.black)
                    .padding(.bottom, 20)

                Group {
                    
                    Text("Name")
                        .font(.custom("Chalkboard SE", size: 18))
                    TextField("", text: $name)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray.opacity(0.4)))

                    
                    Text("Email")
                        .font(.custom("Chalkboard SE", size: 18))
                    TextField("", text: $email)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray.opacity(0.4)))
                    if let emailError = emailError {
                        Text(emailError)
                            .font(.custom("Chalkboard SE", size: 14))
                            .foregroundColor(.red)
                    }

                    
                    Text("Password")
                        .font(.custom("Chalkboard SE", size: 18))
                    SecureField("", text: $password)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray.opacity(0.4)))
                    if let passwordError = passwordError {
                        Text(passwordError)
                            .font(.custom("Chalkboard SE", size: 14))
                            .foregroundColor(.red)
                    }

                    Text("Confirm Password")
                        .font(.custom("Chalkboard SE", size: 18))
                    SecureField("", text: $confirmPassword)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray.opacity(0.4)))
                    if let confirmError = confirmError {
                        Text(confirmError)
                            .font(.custom("Chalkboard SE", size: 14))
                            .foregroundColor(.red)
                    }
                }

                Spacer()

                
                Button(action: {
                    if !name.isEmpty && emailError == nil && passwordError == nil && confirmError == nil {
                        UserDefaults.standard.set(name, forKey: "name")
                        UserDefaults.standard.set(email, forKey: "email")
                        UserDefaults.standard.set(password, forKey: "password")

                        hasAccount = true       
                        isLoggedIn = true
                        isSignedUp = true
                    }
                }) {
                    Text("Sign Up")
                        .font(.custom("Chalkboard SE", size: 20))
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(red: 211/255, green: 194/255, blue: 163/255))
                        .cornerRadius(30)
                }
                .padding(.bottom, 50)
            }
            .padding(.horizontal, 30)
            .background(Color("SplashBackground"))
            .ignoresSafeArea()
        }
    }
}
