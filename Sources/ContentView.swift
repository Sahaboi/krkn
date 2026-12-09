import SwiftUI

@main
struct KrknApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.light)
        }
    }
}

struct CaptchaChar: Identifiable {
    let id = UUID()
    let char: Character
    let angle: Double
    let offsetY: CGFloat
    let fontSize: CGFloat
}

struct ContentView: View {
    @State private var selectedTab = 0
    @State private var login = ""
    @State private var password = ""
    @State private var captcha = ""
    @State private var captchaChars: [CaptchaChar] = []

    var body: some View {
        ZStack {
            Color(white: 0.97)
                .ignoresSafeArea()

            VStack(spacing: 20) {
                Image("AppLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 52)
                    .padding(.top, 8)

                HStack(spacing: 0) {
                    Button {
                        selectedTab = 0
                    } label: {
                        Text("Вход")
                            .font(.system(size: 16, weight: selectedTab == 0 ? .medium : .regular))
                            .foregroundColor(selectedTab == 0 ? .black : Color(white: 0.6))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                    }

                    Button {
                        selectedTab = 1
                    } label: {
                        Text("Регистрация")
                            .font(.system(size: 16, weight: selectedTab == 1 ? .medium : .regular))
                            .foregroundColor(selectedTab == 1 ? .black : Color(white: 0.6))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                    }
                }
                .overlay(
                    Rectangle()
                        .frame(height: 1)
                        .foregroundColor(Color.gray.opacity(0.2)),
                    alignment: .bottom
                )

                VStack(spacing: 14) {
                    TextField(
                        "",
                        text: $login,
                        prompt: Text("Логин").foregroundColor(Color(white: 0.55))
                    )
                    .foregroundColor(.black)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .padding(.horizontal, 14)
                    .frame(height: 48)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.gray.opacity(0.25), lineWidth: 1)
                    )

                    SecureField(
                        "",
                        text: $password,
                        prompt: Text("Пароль").foregroundColor(Color(white: 0.55))
                    )
                    .foregroundColor(.black)
                    .padding(.horizontal, 14)
                    .frame(height: 48)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.gray.opacity(0.25), lineWidth: 1)
                    )

                    // Случайная капча (нажмите на неё, чтобы обновить)
                    ZStack {
                        LinearGradient(
                            colors: [Color(white: 0.50), Color(white: 0.30)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )

                        HStack(spacing: 12) {
                            ForEach(0..<14, id: \.self) { _ in
                                Rectangle()
                                    .fill(Color.black.opacity(0.08))
                                    .frame(width: 4)
                            }
                        }

                        HStack(spacing: 8) {
                            ForEach(captchaChars) { item in
                                Text(String(item.char))
                                    .font(.system(size: item.fontSize, weight: .heavy))
                                    .foregroundColor(Color.white.opacity(0.85))
                                    .rotationEffect(.degrees(item.angle))
                                    .offset(y: item.offsetY)
                                    .shadow(color: .black.opacity(0.45), radius: 2, x: 2, y: 4)
                            }
                        }
                    }
                    .frame(height: 110)
                    .frame(maxWidth: .infinity)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    .onTapGesture {
                        regenerateCaptcha()
                    }

                    TextField(
                        "",
                        text: $captcha,
                        prompt: Text("Введите капчу").foregroundColor(Color(white: 0.55))
                    )
                    .foregroundColor(.black)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .padding(.horizontal, 14)
                    .frame(height: 48)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.gray.opacity(0.25), lineWidth: 1)
                    )
                }

                Button {
                    regenerateCaptcha()
                } label: {
                    Text(selectedTab == 0 ? "Войти" : "Зарегистрироваться")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(Color.black)
                        .cornerRadius(10)
                }
                .padding(.top, 4)
            }
            .padding(24)
            .background(Color.white)
            .cornerRadius(16)
            .shadow(color: .black.opacity(0.08), radius: 14, x: 0, y: 4)
            .padding(.horizontal, 16)
        }
        .onAppear {
            if captchaChars.isEmpty {
                regenerateCaptcha()
            }
        }
    }

    private func regenerateCaptcha() {
        let alphabet = Array("АБВГДЕЖЗИКЛМНОПРСТУФХЦЧШЩЭЮЯ")
        captchaChars = (0..<7).map { _ in
            CaptchaChar(
                char: alphabet.randomElement()!,
                angle: Double.random(in: -22...22),
                offsetY: CGFloat.random(in: -12...12),
                fontSize: CGFloat.random(in: 24...32)
            )
        }
    }
}
