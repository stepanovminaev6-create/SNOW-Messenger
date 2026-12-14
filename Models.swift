import Foundation

struct ChatItem: Identifiable {
    let id: Int
    let title: String
    let message: String
    let time: String
    let symbol: String
    let tintName: String
    var unread: Int = 0
    var isGroup: Bool = false
}

enum ChatFilter: String, CaseIterable {
    case all = "Все"
    case personal = "Личные"
    case groups = "Группы"
    case channels = "Каналы"
}

enum AppTab: String, CaseIterable {
    case chats = "Чаты"
    case contacts = "Контакты"
    case calls = "Звонки"
    case settings = "Настройки"

    var icon: String {
        switch self {
        case .chats: return "bubble.left.and.bubble.right.fill"
        case .contacts: return "person.crop.circle"
        case .calls: return "phone.fill"
        case .settings: return "gearshape.fill"
        }
    }
}

enum LoginStep {
    case phone, code, password
}
