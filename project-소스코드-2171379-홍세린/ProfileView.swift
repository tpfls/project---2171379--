import SwiftUI


struct BucketItem {
    var text: String
    var isDone: Bool
}


struct ProfileView: View {
    @AppStorage("isLoggedIn") var isLoggedIn: Bool = true

    @State private var currentDate = Date()
    @State private var bucketList = [
        BucketItem(text: "Read more books", isDone: true),
        BucketItem(text: "Read more books", isDone: false)
    ]
    @State private var isEditing = false
    @State private var userName: String = "User"

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
           
                HStack {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("My Page")
                            .font(.custom("Chalkboard SE", size: 40))
                            .foregroundColor(.black)
                            .padding(.leading, 12)
                            .frame(maxWidth: .infinity, alignment: .leading)

                        HStack(spacing: 16) {
                            ZStack {
                                Circle()
                                    .fill(Color(red: 0.956, green: 0.917, blue: 0.847))
                                    .frame(width: 72, height: 72)
                                Text(String(userName.prefix(1)))
                                    .font(.custom("Chalkboard SE", size: 40))
                                    .foregroundColor(.black)
                            }
                            Text(userName)
                                .font(.custom("Chalkboard SE", size: 28))
                            Spacer()
                            Button(action: {}) {
                                Text("Edit Profile")
                                    .font(.custom("Chalkboard SE", size: 18))
                                    .foregroundColor(.black)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 6)
                                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.black))
                            }
                        }
                    }
                }
                .padding(.horizontal)

                
                CalendarView(currentDate: $currentDate)
                    .padding(.horizontal, 20)

                VStack(alignment: .leading, spacing: 16) {
              
                    HStack {
                        Text("Bucket List")
                            .font(.custom("Chalkboard SE", size: 26))

                        Spacer()

                        Button(action: {
                            bucketList.append(BucketItem(text: "", isDone: false))
                        }) {
                            Text("+")
                                .font(.custom("Chalkboard SE", size: 24))
                                .foregroundColor(.black)
                                .padding(.horizontal, 2)
                        }
                    }

            
                    ForEach(bucketList.indices, id: \.self) { index in
                        VStack(spacing: 6) {
                            HStack {
                                Button(action: {
                                    bucketList[index].isDone.toggle()
                                }) {
                                    Image(systemName: bucketList[index].isDone ? "checkmark.square" : "square")
                                        .foregroundColor(bucketList[index].isDone ? .gray : .black)
                                }

                                TextField("Edit item", text: $bucketList[index].text)
                                    .font(.custom("Chalkboard SE", size: 22))
                                    .foregroundColor(bucketList[index].isDone ? .gray : .black)

                                Spacer()

                                Button(action: {
                                    bucketList.remove(at: index)
                                }) {
                                    Text("-")
                                        .font(.custom("Chalkboard SE", size: 24))
                                        .foregroundColor(.black)
                                        .padding(.horizontal, 4)
                                }
                            }
                            Divider()
                                .background(Color.gray.opacity(0.4))
                        }
                    }

               
                    Button(action: {
                        isLoggedIn = false  // SplashView가 LoginView로 전환되도록
                    }) {
                        Text("Log out")
                            .font(.custom("Chalkboard SE", size: 20))
                            .foregroundColor(.black)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 6)
                            .background(Color.white)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.black, lineWidth: 1)
                            )
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.top, 12)
                }
                .padding(.horizontal, 20)

                Spacer()
            }
            .padding(.vertical)
            .padding(.bottom, 100)
        }
        .background(Color(red: 0.996, green: 0.973, blue: 0.937))
        .onAppear {
            userName = UserDefaults.standard.string(forKey: "name") ?? "User"
        }
    }
}


    struct CalendarView: View {
        @Binding var currentDate: Date

        private let columns = Array(repeating: GridItem(.fixed(32), spacing: 0), count: 7)

        private var calendar: Calendar {
            var cal = Calendar.current
            cal.firstWeekday = 1 // Sunday 시작
            return cal
        }

        var body: some View {
            VStack(spacing: 10) {
             
                HStack {
                    Button(action: {
                        currentDate = calendar.date(byAdding: .month, value: -1, to: currentDate)!
                    }) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.black)
                    }

                    Spacer()
                    Text(monthYearString(from: currentDate))
                        .font(.custom("Chalkboard SE", size: 24))
                        .foregroundColor(.black)
                    Spacer()

                    Button(action: {
                        currentDate = calendar.date(byAdding: .month, value: 1, to: currentDate)!
                    }) {
                        Image(systemName: "chevron.right")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.black)
                    }
                }
                .padding(.horizontal)

              
                LazyVGrid(columns: columns, spacing: 10) {
                 
                    let daysOfWeek = ["S", "M", "T", "W", "T", "F", "S"]
                    ForEach(daysOfWeek.indices, id: \.self) { index in
                        Text(daysOfWeek[index])
                            .font(.custom("Chalkboard SE", size: 18))
                            .frame(width: 32, height: 32)
                            .foregroundColor(.black)
                    }


                   
                    let days = generateDays(for: currentDate)
                    let firstDayOfMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: currentDate))!
                    let weekday = calendar.component(.weekday, from: firstDayOfMonth)
                    let leadingEmpty = (weekday - calendar.firstWeekday + 7) % 7
                    let paddedDays: [Date?] = Array(repeating: nil, count: leadingEmpty) + days

                    ForEach(paddedDays.indices, id: \.self) { index in
                        if let date = paddedDays[index] {
                            Text("\(calendar.component(.day, from: date))")
                                .font(.custom("Chalkboard SE", size: 18))
                                .frame(width: 32, height: 32)
                                .foregroundColor(.black)
                        } else {
                            Color.clear
                                .frame(width: 32, height: 32)
                        }
                    }
                }
                .padding(.top, 5)
            }
            .padding()
            .background(Color.white)
            .cornerRadius(20)
            .overlay(RoundedRectangle(cornerRadius: 20).stroke(Color.black, lineWidth: 1))
            .padding(.horizontal, 20)
        }

        private func monthYearString(from date: Date) -> String {
            let formatter = DateFormatter()
            formatter.dateFormat = "MMMM yyyy"
            return formatter.string(from: date)
        }

        private func generateDays(for date: Date) -> [Date] {
            guard let range = calendar.range(of: .day, in: .month, for: date),
                  let startOfMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: date))
            else { return [] }

            return range.compactMap { day in
                calendar.date(byAdding: .day, value: day - 1, to: startOfMonth)
            }
        }
    }


    extension Array {
        func chunked(into size: Int) -> [[Element]] {
            stride(from: 0, to: count, by: size).map {
                Array(self[$0..<Swift.min($0 + size, count)])
            }
        }
    }




