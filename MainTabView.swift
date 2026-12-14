import SwiftUI

struct MainTabView: View {
    @State private var selected: AppTab = .chats

    var body: some View {
        VStack(spacing: 0) {
            Group {
                switch selected {
                case .chats: ChatListView()
                case .contacts: SimplePage(title: "Контакты", subtitle: "Контакты Telegram появятся после подключения TDLib.", icon: "person.2")
                case .calls: SimplePage(title: "Звонки", subtitle: "История звонков появится после подключения TDLib.", icon: "phone")
                case .settings: SettingsView()
                }
            }
            HStack(spacing: 0) {
                ForEach(AppTab.allCases, id: \.self) { tab in
                    Button { selected = tab } label: {
                        VStack(spacing: 6) {
                            Image(systemName: tab.icon).font(.system(size: 19, weight: .medium))
                            Text(tab.rawValue).font(.system(size: 11, weight: .medium))
                        }
                        .foregroundStyle(selected == tab ? SnowTheme.blue : SnowTheme.muted)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 13)
                    }
                }
            }
            .background(SnowTheme.panel, in: RoundedRectangle(cornerRadius: 22))
            .overlay(RoundedRectangle(cornerRadius: 22).stroke(.white.opacity(0.08), lineWidth: 1))
            .padding(.horizontal, 16)
            .padding(.bottom, 8)
        }
        .background(SnowTheme.background.ignoresSafeArea())
    }
}

struct SimplePage: View {
    let title: String
    let subtitle: String
    let icon: String

    var body: some View {
        VStack(spacing: 18) {
            Image(systemName: icon).font(.system(size: 42)).foregroundStyle(SnowTheme.blue)
            Text(title).font(.system(size: 30, weight: .bold))
            Text(subtitle).font(.body).foregroundStyle(SnowTheme.muted).multilineTextAlignment(.center)
        }
        .padding(28)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
