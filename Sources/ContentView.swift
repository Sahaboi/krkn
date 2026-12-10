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
    let tiltX: Double
    let tiltY: Double
    let offsetY: CGFloat
    let fontSize: CGFloat
}

struct CaptchaView: View {
    let chars: [CaptchaChar]

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(white: 0.54), Color(white: 0.34)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            // Vertical textured stripes
            HStack(spacing: 11) {
                ForEach(0..<20, id: \.self) { index in
                    Rectangle()
                        .fill(Color.black.opacity(index % 2 == 0 ? 0.09 : 0.04))
                        .frame(width: 5)
                }
            }
            .rotationEffect(.degrees(-4))
            .scaleEffect(1.2)

            // Volumetric diagonal light rays from top
            GeometryReader { geo in
                ZStack {
                    ForEach(0..<5, id: \.self) { idx in
                        Path { path in
                            let startX = geo.size.width * (0.15 + CGFloat(idx) * 0.16)
                            path.move(to: CGPoint(x: startX, y: -10))
                            path.addLine(to: CGPoint(x: startX + 24, y: -10))
                            path.addLine(to: CGPoint(x: startX - 55, y: geo.size.height + 10))
                            path.addLine(to: CGPoint(x: startX - 95, y: geo.size.height + 10))
                            path.closeSubpath()
                        }
                        .fill(
                            LinearGradient(
                                colors: [Color.black.opacity(0.22), Color.clear],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .blur(radius: 4)
                    }
                }
            }

            // 3D-styled Cyrillic characters with cast shadows
            HStack(spacing: 6) {
                ForEach(chars) { item in
                    ZStack {
                        // Cast shadow on background
                        Text(String(item.char))
                            .font(.system(size: item.fontSize, weight: .heavy))
                            .foregroundColor(Color.black.opacity(0.45))
                            .scaleEffect(x: 1.05, y: 0.78)
                            .rotationEffect(.degrees(item.angle))
                            .offset(x: 3, y: item.offsetY + 14)
                            .blur(radius: 2.5)

                        // Extrusion depth layer
                        Text(String(item.char))
                            .font(.system(size: item.fontSize, weight: .heavy))
                            .foregroundColor(Color(white: 0.24))
                            .rotationEffect(.degrees(item.angle))
                            .rotation3DEffect(.degrees(item.tiltX), axis: (x: 1, y: 0, z: 0))
                            .rotation3DEffect(.degrees(item.tiltY), axis: (x: 0, y: 1, z: 0))
                            .offset(x: 1.5, y: item.offsetY + 2)

                        // Main shaded character
                        Text(String(item.char))
                            .font(.system(size: item.fontSize, weight: .heavy))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [Color(white: 0.92), Color(white: 0.62)],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                            .rotationEffect(.degrees(item.angle))
                            .rotation3DEffect(.degrees(item.tiltX), axis: (x: 1, y: 0, z: 0))
                            .rotation3DEffect(.degrees(item.tiltY), axis: (x: 0, y: 1, z: 0))
                            .offset(y: item.offsetY)
                            .shadow(color: .black.opacity(0.35), radius: 2, x: 1, y: 3)
                    }
                }
            }
            .padding(.horizontal, 12)
        }
        .frame(height: 112)
        .frame(maxWidth: .infinity)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

struct ContentView: View {
    @State private var selectedTab = 0
    @State private var login = ""
    @State private var password = ""
    @State private var captcha = ""
    @State private var captchaChars: [CaptchaChar] = []

    private let placeholderColor = Color(white: 0.45)

    var body: some View {
        ZStack {
            Color(white: 0.97)
                .ignoresSafeArea()

            VStack(spacing: 18) {
                VStack(spacing: 4) {
                    Image("AppLogo")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 36)

                    HStack(spacing: 5) {
                        Text("KRAKEN")
                            .font(.system(size: 17, weight: .black))
                            .tracking(0.5)
                            .foregroundColor(.black)

                        HStack(spacing: 2) {
                            Image(systemName: "iphone")
                                .font(.system(size: 10, weight: .semibold))
                            Text("iPhone")
                                .font(.system(size: 10, weight: .semibold))
                        }
                        .foregroundColor(Color(white: 0.35))
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(Color(white: 0.93))
                        .cornerRadius(5)
                    }
                }
                .padding(.top, 4)

                HStack(spacing: 0) {
                    Button {
                        selectedTab = 0
                    } label: {
                        Text("Вход")
                            .font(.system(size: 16, weight: selectedTab == 0 ? .regular : .light))
                            .foregroundColor(selectedTab == 0 ? .black : Color(white: 0.50))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                    }

                    Button {
                        selectedTab = 1
                    } label: {
                        Text("Регистрация")
                            .font(.system(size: 16, weight: selectedTab == 1 ? .regular : .light))
                            .foregroundColor(selectedTab == 1 ? .black : Color(white: 0.50))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                    }
                }
                .overlay(
                    Rectangle()
                        .frame(height: 1)
                        .foregroundColor(Color.gray.opacity(0.25)),
                    alignment: .bottom
                )

                VStack(spacing: 14) {
                    ZStack(alignment: .leading) {
                        if login.isEmpty {
                            Text("Логин")
                                .foregroundColor(placeholderColor)
                        }
                        TextField("", text: $login)
                            .foregroundColor(.black)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                    }
                    .padding(.horizontal, 14)
                    .frame(height: 48)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.gray.opacity(0.30), lineWidth: 1)
                    )

                    ZStack(alignment: .leading) {
                        if password.isEmpty {
                            Text("Пароль")
                                .foregroundColor(placeholderColor)
                        }
                        SecureField("", text: $password)
                            .foregroundColor(.black)
                    }
                    .padding(.horizontal, 14)
                    .frame(height: 48)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.gray.opacity(0.30), lineWidth: 1)
                    )

                    CaptchaView(chars: captchaChars)
                        .onTapGesture {
                            regenerateCaptcha()
                        }

                    ZStack(alignment: .leading) {
                        if captcha.isEmpty {
                            Text("Введите капчу")
                                .foregroundColor(placeholderColor)
                        }
                        TextField("", text: $captcha)
                            .foregroundColor(.black)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                    }
                    .padding(.horizontal, 14)
                    .frame(height: 48)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.gray.opacity(0.30), lineWidth: 1)
                    )
                }
                .tint(.black)

                Button {
                    regenerateCaptcha()
                } label: {
                    Text(selectedTab == 0 ? "Войти" : "Зарегистрироваться")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(Color.black)
                        .cornerRadius(8)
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
                tiltX: Double.random(in: -25...25),
                tiltY: Double.random(in: -30...30),
                offsetY: CGFloat.random(in: -14...14),
                fontSize: CGFloat.random(in: 24...33)
            )
        }
    }
}
