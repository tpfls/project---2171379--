import SwiftUI

struct LoginView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var errorMessage: String = ""

    @AppStorage("email") private var savedEmail: String = ""
    @AppStorage("password") private var savedPassword: String = ""
    @AppStorage("isLoggedIn") private var isLoggedIn: Bool = false

    var body: some View {
        VStack {
            Spacer()

            VStack(alignment: .leading, spacing: 20) {
                
                Text("Login")
                    .font(.custom("Chalkboard SE", size: 45))
                    .foregroundColor(.black)

               
                Text("Email")
                    .font(.custom("Chalkboard SE", size: 18))
                TextField("", text: $email)
                    .padding()
                    .background(Color.white)
                    .cornerRadius(10)
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray.opacity(0.4)))

        
                Text("Password")
                    .font(.custom("Chalkboard SE", size: 18))
                SecureField("", text: $password)
                    .padding()
                    .background(Color.white)
                    .cornerRadius(10)
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray.opacity(0.4)))

              
                if !errorMessage.isEmpty {
                    Text(errorMessage)
                        .font(.custom("Chalkboard SE", size: 16))
                        .foregroundColor(.red)
                }

           
                Button(action: {
                   
                    let enteredEmail = email.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
                    let enteredPassword = password.trimmingCharacters(in: .whitespacesAndNewlines)

                    let storedEmail = savedEmail.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
                    let storedPassword = savedPassword.trimmingCharacters(in: .whitespacesAndNewlines)

                    if enteredEmail == storedEmail && enteredPassword == storedPassword {
                        isLoggedIn = true
                    } else {
                        errorMessage = "이메일 또는 비밀번호가 일치하지 않습니다."
                    }
                }) {
                    Text("Login")
                        .font(.custom("Chalkboard SE", size: 20))
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(red: 211/255, green: 194/255, blue: 163/255))
                        .cornerRadius(30)
                }
                .padding(.top, 10)
            }
            .padding(.horizontal, 30)

            Spacer()
        }
        .background(Color("SplashBackground"))
        .ignoresSafeArea()
    }
}
