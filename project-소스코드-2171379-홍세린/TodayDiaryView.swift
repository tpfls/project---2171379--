import SwiftUI

// MARK: - 질문 모델 & 로딩 함수

struct Question: Codable, Identifiable {
    var id: Int { day }
    let day: Int
    let question: String
}

func loadQuestions() -> [Question] {
    if let url = Bundle.main.url(forResource: "question", withExtension: "json"),
       let data = try? Data(contentsOf: url),
       let questions = try? JSONDecoder().decode([Question].self, from: data) {
        return questions
    }
    return []
}

// MARK: - 메인 View

struct TodayDiaryView: View {
    @State private var text: String = ""
    @State private var selectedTab: Int = 1

    let questions = loadQuestions()

    var todayDayOfYear: Int {
        let calendar = Calendar.current
        let date = Date()
        return calendar.ordinality(of: .day, in: .year, for: date) ?? 1
    }

    var todayQuestion: String {
        questions.first(where: { $0.day == todayDayOfYear })?.question ?? "오늘의 질문을 불러올 수 없어요."
    }

    var body: some View {
        VStack {
            HeaderView()
            PromptView(questionText: todayQuestion)
            DiaryTextEditorView(text: $text)
            EmojiPickerView()
            ActionButtonsView()
            Spacer()
        }
        .padding()
        .background(Color(red: 0.996, green: 0.973, blue: 0.937))
        .overlay(
            VStack {
                Spacer()
                AppBarView(selectedTab: $selectedTab)
            }
        )
        .ignoresSafeArea(edges: .bottom)
    }
}

// MARK: - 헤더

struct HeaderView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("My Diary")
                .font(.custom("Chalkboard SE", size: 40))
                .foregroundColor(.black)

            Text(formattedDate())
                .font(.custom("Chalkboard SE", size: 30))
                .foregroundColor(Color(red: 130/255, green: 124/255, blue: 114/255))
                .padding(.top, 0)
        }
        .padding(.leading, 12)
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    func formattedDate() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM d"
        return formatter.string(from: Date())
    }
}

// MARK: - 질문 출력

struct PromptView: View {
    var questionText: String

    var body: some View {
        VStack(spacing: 5) {
            Text(questionText)
                .font(.custom("Chalkboard SE", size: 35))
                .foregroundColor(.black)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)
                .padding(.top, -10)

            Rectangle()
                .fill(Color(red: 0.88, green: 0.83, blue: 0.76))
                .frame(height: 2)
                .padding(.horizontal, 20)
                .padding(.top, 10)
        }
        .padding(.top, 20)
    }
}

// MARK: - 다이어리 텍스트 입력

struct DiaryTextEditorView: View {
    @Binding var text: String

    var body: some View {
        ZStack(alignment: .topLeading) {
            if text.isEmpty {
                Text("Write here...")
                    .foregroundColor(Color(red: 166/255, green: 161/255, blue: 153/255))
                    .font(.custom("Chalkboard SE", size: 25))
                    .padding(.top, 20)
                    .padding(.leading, 30)
            }

            TextEditor(text: $text)
                .font(.custom("Chalkboard SE", size: 22))
                .padding(16)
                .lineSpacing(8)
                .opacity(text.isEmpty ? 0.4 : 1)
                .background(Color.clear)
        }
        .frame(width: 330 ,height: 200)
        .background(Color.white)
        .cornerRadius(25)
        .overlay(
            RoundedRectangle(cornerRadius: 25)
                .stroke(Color.black, lineWidth: 1)
        )
        .padding(.top, 10)
    }
}

// MARK: - 이모지 선택

struct EmojiPickerView: View {
    let emojiImages = ["emoji_happy", "emoji_neutral", "emoji_sad"]

    var body: some View {
        HStack(spacing: 50) {
            ForEach(emojiImages, id: \.self) { name in
                Image(name)
                    .resizable()
                    .renderingMode(.original)
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 50, height: 50)
            }
        }
        .padding(.top, 29)
    }
}

// MARK: - 버튼

struct ActionButtonsView: View {
    var body: some View {
        HStack(spacing: 50) {
            Text("Cancel")
                .font(.custom("Chalkboard SE", size: 35))
                .foregroundColor(.black)
                .padding(.top,25)

            Text("Save")
                .font(.custom("Chalkboard SE", size: 35))
                .foregroundColor(.white)
                .frame(width: 120, height: 55)
                .background(Color(red: 0.749, green: 0.678, blue: 0.576))
                .cornerRadius(25)
                .padding(.top,25)
        }
        .padding(.top, 0)
    }
}
