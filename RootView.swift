import SwiftUI

struct RootView: View {
    @EnvironmentObject private var session: AppSession

    var body: some View {
        ZStack {
            SnowTheme.background.ignoresSafeArea()
            if session.isAuthenticated {
                MainTabView()
            } else {
                LoginView()
            }
        }
        .overlay(alignment: .topTrailing) {
            SnowParticles().allowsHitTesting(false)
                .frame(width: 150, height: 190)
                .padding(.trailing, 10)
                .opacity(0.7)
        }
    }
}

struct SnowParticles: View {
    var body: some View {
        GeometryReader { proxy in
            ForEach(0..<18, id: \.self) { i in
                Circle()
                    .fill(Color.white.opacity(i.isMultiple(of: 3) ? 0.75 : 0.35))
                    .frame(width: i.isMultiple(of: 4) ? 3 : 2)
                    .position(
                        x: CGFloat((i * 37) % max(Int(proxy.size.width), 1)),
                        y: CGFloat((i * 53) % max(Int(proxy.size.height), 1))
                    )
            }
        }
    }
}
