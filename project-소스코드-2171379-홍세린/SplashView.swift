import SwiftUI

struct SplashView: View {
    @State private var isActive = false

    @AppStorage("hasAccount") var hasAccount: Bool = false
    @AppStorage("isLoggedIn") var isLoggedIn: Bool = false

    var body: some View {
        if isActive {
            if !hasAccount {
                SignUpView()
            } else if !isLoggedIn {
                LoginView()
            } else {
                MainView()
            }
        } else {
            VStack(spacing: 0) {
                Spacer()

                Text("Daily Q")
                    .font(.custom("Chalkboard SE", size: 70))
                    .foregroundColor(.black)
                    .padding(.bottom, -80)

                Text("?")
                    .font(.custom("Chalkboard SE", size: 250))
                    .foregroundColor(.black)

                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color("SplashBackground"))
            .ignoresSafeArea()
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                    withAnimation {
                        isActive = true
                    }
                }
            }
        }
    }
}
