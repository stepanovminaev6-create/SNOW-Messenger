import SwiftUI

struct LoginView: View {
    @State private var step: LoginStep = .phone
    @State private var phone = ""
    @State private var code = ""
    @State private var password = ""
    @State private var alertMessage: String?
    private let service = TDLibService()

    var body: some View {
        VStack(alignment: .leading, spacing: 22) {
            Spacer()
            HStack(spacing: 10) {
                Image(systemName: "snowflake")
                    .font(.system(size: 34, weight: .medium))
                    .foregroundStyle(SnowTheme.blue)
                Text("SNOW").font(.system(size: 28, weight: .bold, design: .rounded))
                Text("MESSENGER").font(.system(size: 12, weight: .semibold)).foregroundStyle(SnowTheme.muted)
            }
            Text(title)
                .font(.system(size: 34, weight: .bold, design: .rounded))
                .foregroundStyle(.white)
            Text(subtitle)
                .font(.system(size: 16))
                .foregroundStyle(SnowTheme.muted)
                .fixedSize(horizontal: false, vertical: true)

            Group {
                switch step {
                case .phone:
                    inputField("Номер телефона", text: $phone, symbol: "phone")
                        .keyboardType(.phonePad)
                case .code:
                    inputField("Код подтверждения", text: $code, symbol: "number")
                        .keyboardType(.numberPad)
                case .password:
                    HStack {
                        Image(systemName: "lock").foregroundStyle(SnowTheme.muted)
                        SecureField("Пароль 2FA", text: $password)
                            .textContentType(.password)
                    }
                    .snowField()
                }
            }

            Button(action: continueTapped) {
                HStack {
                    Text(buttonTitle)
                    Spacer()
                    Image(systemName: "arrow.right")
                }
                .font(.system(size: 17, weight: .semibold))
                .foregroundStyle(SnowTheme.background)
                .padding(18)
                .background(SnowTheme.blue, in: RoundedRectangle(cornerRadius: 18))
            }

            Text("Пока доступен только интерфейс. Подключение Telegram через TDLib ещё не настроено.")
                .font(.footnote)
                .foregroundStyle(SnowTheme.muted)
                .padding(.top, 6)
            Spacer()
            Text("Защищённый сторонний клиент Telegram")
                .font(.caption)
                .foregroundStyle(SnowTheme.muted)
                .frame(maxWidth: .infinity)
        }
        .padding(24)
        .alert("SNOW Messenger", isPresented: Binding(
            get: { alertMessage != nil },
            set: { if !$0 { alertMessage = nil } }
        )) {
            Button("Понятно", role: .cancel) { alertMessage = nil }
        } message: {
            Text(alertMessage ?? "")
        }
    }

    private var title: String {
        switch step {
        case .phone: return "Твои чаты.\nЗимняя атмосфера."
        case .code: return "Проверь код"
        case .password: return "Пароль 2FA"
        }
    }

    private var subtitle: String {
        switch step {
        case .phone: return "Войди по номеру телефона, чтобы продолжить."
        case .code: return "Когда TDLib будет подключена, сюда придёт код подтверждения Telegram."
        case .password: return "Введи пароль двухэтапной проверки Telegram."
        }
    }

    private var buttonTitle: String {
        switch step {
        case .phone: return "Продолжить"
        case .code: return "Подтвердить"
        case .password: return "Войти"
        }
    }

    @ViewBuilder
    private func inputField(_ title: String, text: Binding<String>, symbol: String) -> some View {
        HStack {
            Image(systemName: symbol).foregroundStyle(SnowTheme.muted)
            TextField(title, text: text)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
        }
        .snowField()
    }

    private func continueTapped() {
        Task {
            do {
                switch step {
                case .phone:
                    try await service.submitPhoneNumber(phone)
                case .code:
                    try await service.submitCode(code)
                case .password:
                    try await service.submitTwoStepPassword(password)
                }
            } catch {
                alertMessage = error.localizedDescription
            }
        }
    }
}

extension View {
    func snowField() -> some View {
        self
            .font(.system(size: 17))
            .foregroundStyle(.white)
            .padding(17)
            .background(SnowTheme.panelLight, in: RoundedRectangle(cornerRadius: 16))
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(.white.opacity(0.07), lineWidth: 1))
    }
}
