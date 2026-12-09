import SwiftUI

@main
struct KrknApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @State private var selectedTab = 0
    @State private var login = ""
    @State private var password = ""
    @State private var captcha = ""

    var body: some View {
        ZStack {
            Color(white: 0.97)
                .ignoresSafeArea()

            VStack(spacing: 20) {
                Image(systemName: "lock.shield")
                    .font(.system(size: 40))
                    .foregroundColor(.black)
                    .padding(.top, 8)

                HStack(spacing: 0) {
                    Button {
                        selectedTab = 0
                    } label: {
                        Text("Вход")
                            .font(.system(size: 16, weight: selectedTab == 0 ? .medium : .regular))
                            .foregroundColor(selectedTab == 0 ? .black : .gray)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                    }

                    Button {
                        selectedTab = 1
                    } label: {
                        Text("Регистрация")
                            .font(.system(size: 16, weight: selectedTab == 1 ? .medium : .regular))
                            .foregroundColor(selectedTab == 1 ? .black : .gray)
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
                    TextField("Логин", text: $login)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .padding(.horizontal, 14)
                        .frame(height: 48)
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.gray.opacity(0.25), lineWidth: 1)
                        )

                    SecureField("Пароль", text: $password)
                        .padding(.horizontal, 14)
                        .frame(height: 48)
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.gray.opacity(0.25), lineWidth: 1)
                        )

                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.gray.opacity(0.35))
                        .frame(height: 100)
                        .overlay(
                            Text("CAPTCHA")
                                .font(.title2.bold())
                                .foregroundColor(.white.opacity(0.8))
                        )

                    TextField("Введите капчу", text: $captcha)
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
                    // Действие при нажатии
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
    }
}
