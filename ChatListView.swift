import SwiftUI

struct ChatListView: View {
    @State private var search = ""
    @State private var filter: ChatFilter = .all

    private let chats = [
        ChatItem(id: 1, title: "Алексей · Избранное", message: "Здесь будут сохранённые сообщения", time: "12:42", symbol: "A", tintName: "blue"),
        ChatItem(id: 2, title: "FACTORY EMPIRE", message: "Зимнее обновление уже близко ❄️", time: "11:18", symbol: "F", tintName: "purple", unread: 2, isGroup: true),
        ChatItem(id: 3, title: "Тестовая беседа", message: "Добро пожаловать в SNOW Messenger", time: "Вчера", symbol: "T", tintName: "teal", isGroup: true)
    ]

    private var visibleChats: [ChatItem] {
        chats.filter { item in
            let matchesSearch = search.isEmpty || item.title.localizedCaseInsensitiveContains(search)
            let matchesFilter = filter == .all || (filter == .groups && item.isGroup) || (filter == .personal && !item.isGroup)
            return matchesSearch && matchesFilter
        }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Твои чаты.")
                        .font(.system(size: 34, weight: .bold, design: .rounded))
                    Text("Зимняя атмосфера.")
                        .font(.system(size: 31, weight: .bold, design: .rounded))
                        .foregroundStyle(SnowTheme.blue)
                    Text("Демонстрационный интерфейс SNOW Messenger.")
                        .font(.subheadline)
                        .foregroundStyle(SnowTheme.muted)
                }
                .padding(.top, 16)

                HStack {
                    Image(systemName: "magnifyingglass").foregroundStyle(SnowTheme.muted)
                    TextField("Поиск", text: $search)
                        .foregroundStyle(.white)
                }
                .snowField()

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 9) {
                        ForEach(ChatFilter.allCases, id: \.self) { item in
                            Button { filter = item } label: {
                                Text(item.rawValue)
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundStyle(filter == item ? SnowTheme.background : SnowTheme.muted)
                                    .padding(.horizontal, 18)
                                    .padding(.vertical, 11)
                                    .background(filter == item ? SnowTheme.ice : SnowTheme.panel, in: Capsule())
                            }
                        }
                    }
                }

                ForEach(visibleChats) { chat in
                    ChatRow(chat: chat)
                }

                Text("Это демонстрационные данные. Реальные чаты и вход в Telegram ещё не подключены.")
                    .font(.footnote)
                    .foregroundStyle(SnowTheme.muted)
                    .padding(.top, 2)
            }
            .padding(.horizontal, 18)
            .padding(.bottom, 20)
        }
    }
}

struct ChatRow: View {
    let chat: ChatItem

    var body: some View {
        HStack(spacing: 13) {
            ZStack {
                Circle().fill(color.opacity(0.85)).frame(width: 58, height: 58)
                Text(chat.symbol).font(.system(size: 24, weight: .semibold)).foregroundStyle(.white)
            }
            VStack(alignment: .leading, spacing: 6) {
                Text(chat.title).font(.system(size: 16, weight: .semibold)).foregroundStyle(.white)
                Text(chat.message).font(.system(size: 13)).foregroundStyle(SnowTheme.muted).lineLimit(1)
            }
            Spacer(minLength: 4)
            VStack(alignment: .trailing, spacing: 8) {
                Text(chat.time).font(.system(size: 11)).foregroundStyle(SnowTheme.muted)
                if chat.unread > 0 {
                    Text("\(chat.unread)").font(.system(size: 11, weight: .bold)).foregroundStyle(SnowTheme.background)
                        .padding(6).background(SnowTheme.blue, in: Circle())
                }
            }
        }
        .padding(13)
        .background(SnowTheme.panel, in: RoundedRectangle(cornerRadius: 22))
        .overlay(RoundedRectangle(cornerRadius: 22).stroke(.white.opacity(0.08), lineWidth: 1))
    }

    private var color: Color {
        switch chat.tintName {
        case "purple": return Color(red: 0.42, green: 0.28, blue: 0.70)
        case "teal": return Color(red: 0.12, green: 0.55, blue: 0.53)
        default: return Color(red: 0.15, green: 0.42, blue: 0.72)
        }
    }
}
