import Foundation

/// Boundary for the real Telegram/TDLib implementation.
/// This starter intentionally does not collect or transmit login credentials.
protocol TelegramService {
    func startAuthorization() async throws
    func submitPhoneNumber(_ phone: String) async throws
    func submitCode(_ code: String) async throws
    func submitTwoStepPassword(_ password: String) async throws
}

/// Placeholder until the official TDLib iOS framework is built and linked.
/// Replace each method with calls to TDLib's JSON client API.
final class TDLibService: TelegramService {
    enum IntegrationError: LocalizedError {
        case frameworkNotLinked

        var errorDescription: String? {
            "TDLib ещё не подключена. Это демонстрационный интерфейс, вход пока недоступен."
        }
    }

    func startAuthorization() async throws { throw IntegrationError.frameworkNotLinked }
    func submitPhoneNumber(_ phone: String) async throws { throw IntegrationError.frameworkNotLinked }
    func submitCode(_ code: String) async throws { throw IntegrationError.frameworkNotLinked }
    func submitTwoStepPassword(_ password: String) async throws { throw IntegrationError.frameworkNotLinked }
}
