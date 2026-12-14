import SwiftUI

struct SettingsView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Настройки").font(.system(size: 32, weight: .bold, design: .rounded))
                HStack(spacing: 14) {
                    Image(systemName: "snowflake").font(.system(size: 30)).foregroundStyle(SnowTheme.blue)
                        .frame(width: 60, height: 60).background(SnowTheme.panelLight, in: Circle())
                    VStack(alignment: .leading, spacing: 4) {
                        Text("SNOW Messenger").font(.headline)
                        Text("Telegram-клиент для iPhone").font(.caption).foregroundStyle(SnowTheme.muted)
                    }
                }
                settingsRow("Уведомления", icon: "bell")
                settingsRow("Конфиденциальность", icon: "lock.shield")
                settingsRow("Оформление", icon: "paintbrush")
                settingsRow("О приложении", icon: "info.circle")
                Text("TDLib не подключена. Авторизация и синхронизация пока недоступны.")
                    .font(.footnote).foregroundStyle(SnowTheme.muted)
                    .padding(16).background(SnowTheme.panel, in: RoundedRectangle(cornerRadius: 16))
            }
            .padding(20)
        }
    }

    private func settingsRow(_ title: String, icon: String) -> some View {
        HStack {
            Image(systemName: icon).foregroundStyle(SnowTheme.blue).frame(width: 26)
            Text(title).foregroundStyle(.white)
            Spacer()
            Image(systemName: "chevron.right").foregroundStyle(SnowTheme.muted)
        }
        .padding(17)
        .background(SnowTheme.panel, in: RoundedRectangle(cornerRadius: 16))
    }
}
