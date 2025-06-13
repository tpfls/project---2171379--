import SwiftUI

struct AppBarView: View {
    @Binding var selectedTab: Int

    var body: some View {
        HStack(spacing: 70) {
            Image("tab_menu")
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .frame(width: 38, height: 40)
                .foregroundColor(selectedTab == 0 ? .white : .gray)
                .offset(y: -4)
                .onTapGesture {
                    selectedTab = 0
                }

            Image("tab_write")
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .frame(width: 38, height: 40)
                .foregroundColor(selectedTab == 1 ? .white : .gray)
                .padding()
                .offset(y: -4)
                .onTapGesture {
                    selectedTab = 1
                }

            Image("tab_profile")
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .frame(width: 38, height: 40)
                .foregroundColor(selectedTab == 2 ? .white : .gray)
                .offset(y: -4)
                .onTapGesture {
                    selectedTab = 2
                }
        }
        .padding(.vertical, 20)
        .frame(maxWidth: .infinity, alignment: .center)
        .edgesIgnoringSafeArea(.bottom)
        .background(Color("AppBarBackground"))
        .cornerRadius(35, corners: [.bottomLeft, .bottomRight])
        .ignoresSafeArea(edges: .bottom)
    }
}
