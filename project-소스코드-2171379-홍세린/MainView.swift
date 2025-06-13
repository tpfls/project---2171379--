import SwiftUI

struct MainView: View {
    @State private var selectedTab: Int = 1

    var body: some View {
        ZStack {
            switch selectedTab {
            case 0:
                DiaryListView()
            case 1:
                TodayDiaryView() 
            case 2:
                ProfileView() 
            default:
                TodayDiaryView()
            }

            VStack {
                Spacer()
                AppBarView(selectedTab: $selectedTab)
            }
        }
        .ignoresSafeArea(edges: .bottom)
    }
}
