import SwiftUI


struct DiaryListView: View {
    @State private var selectedYear = "2025"
    @State private var selectedMonth = "May"

    let diaryData: [DiaryEntry] = [
        DiaryEntry(date: "April 4", emoji: "😐", preview: "Took a walk ..."),
        DiaryEntry(date: "April 5", emoji: "☹️", preview: "I'm tired ...")
    ]

    var body: some View {
        VStack(alignment: .leading) {
            DiaryListTitleView()
            DiaryListPickerView(selectedYear: $selectedYear, selectedMonth: $selectedMonth)
            DividerView()
            DiaryCardsView(diaryData: diaryData)
            Spacer()
        }
        .padding()
        .background(Color(red: 0.996, green: 0.973, blue: 0.937))
    }
}


struct DiaryListTitleView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("My Diary")
                .font(.custom("Chalkboard SE", size: 40))
                .foregroundColor(.black)
        }
        .padding(.leading, 17)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}



struct DiaryListPickerView: View {
    @Binding var selectedYear: String
    @Binding var selectedMonth: String

    let years = ["2024", "2025", "2026", "2027"]
    let months = ["January", "February", "March", "April", "May", "June",
                  "July", "August", "September", "October", "November", "December"]

    var body: some View {
        HStack(spacing: 20) {
            // Year Picker
            Picker("Year", selection: $selectedYear) {
                ForEach(years, id: \.self) { year in
                    Text(year)
                        .font(.custom("Chalkboard SE", size: 22))
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)
                        .frame(maxWidth: .infinity, alignment: .center)
                }
            }
            .pickerStyle(MenuPickerStyle())
            .frame(width: 160, height: 45)
            .accentColor(.black)
            .background(Color.white)
            .cornerRadius(12)
            .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.black, lineWidth: 1))

            // Month Picker
            Picker("Month", selection: $selectedMonth) {
                ForEach(months, id: \.self) { month in
                    Text(month)
                        .font(.custom("Chalkboard SE", size: 22))
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)
                        .frame(maxWidth: .infinity, alignment: .center)
                }
            }
            .pickerStyle(MenuPickerStyle())
            .frame(width: 160, height: 45)
            .background(Color.white)
            .accentColor(.black)
            .cornerRadius(12)
            .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.black, lineWidth: 1))
        }
        .padding(.horizontal, 20)
    }
}


struct DividerView: View {
    var body: some View {
        Rectangle()
            .fill(Color(red: 0.88, green: 0.83, blue: 0.76))
            .frame(height: 2)
            .padding(.horizontal, 20)
            .padding(.vertical, 10)
    }
}


struct DiaryCardsView: View {
    let diaryData: [DiaryEntry]

    var body: some View {
        ScrollView {
            VStack(spacing: 18) {
                ForEach(diaryData) { entry in
                    HStack {
                        VStack(alignment: .leading, spacing: 6) {
                            Text(entry.date)
                                .font(.custom("Chalkboard SE", size: 22))
                            HStack {
                                Text(entry.emoji)
                                    .font(.system(size: 22))
                                Text(entry.preview)
                                    .font(.custom("Chalkboard SE", size: 20))
                            }
                        }
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.system(size: 18))
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.white)
                    .cornerRadius(18)
                    .overlay(
                        RoundedRectangle(cornerRadius: 18)
                            .stroke(Color.black, lineWidth: 1)
                    )
                }
                .padding(.horizontal, 20)
            }
        }
    }
}


struct DiaryEntry: Identifiable {
    let id = UUID()
    let date: String
    let emoji: String
    let preview: String
}
