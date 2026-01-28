import SwiftUI

struct Settings: View {
    @ObservedObject private var soundManager = SoundManager.shared
    @State var coin = UserDefaultsManager.shared.coins
    @StateObject var settingsModel =  SettingsViewModel()
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        ZStack {
            ZStack(alignment: .top) {
                LinearGradient(colors: [Color(red: 17/255, green: 7/255, blue: 97/255),
                                        Color(red: 43/255, green: 20/255, blue: 178/255)], startPoint: .top, endPoint: .bottom).ignoresSafeArea()
                
                ZStack(alignment: .bottom) {
                    Color(red: 12/255, green: 5/255, blue: 86/255)
                        .frame(height: 130)
                    
                    Color.white
                        .frame(height: 1)
                }
            }
            .ignoresSafeArea()
            
            VStack(spacing: 13) {
                HStack {
                    Text("Ocean Fortune")
                        .font(.custom("Poppins-Bold", size: 24))
                        .foregroundStyle(.white)
                        .shadow(color: .gray, radius: 0, y: 1)
                        .multilineTextAlignment(.center)
                    
                    Spacer()
                    
                    Rectangle()
                        .fill(.clear)
                        .frame(width: 117, height: 46)
                        .overlay {
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(LinearGradient(colors: [Color(red: 195/255, green: 31/255, blue: 255/255),
                                                                Color(red: 228/255, green: 173/255, blue: 248/255)], startPoint: .top, endPoint: .bottom), lineWidth: 2)
                                .overlay {
                                    HStack {
                                        Image("coin")
                                            .resizable()
                                            .frame(width: 32, height: 34)
                                        
                                        Text("\(coin)")
                                            .font(.custom("Poppins-Bold", size: 16))
                                            .foregroundStyle(.white)
                                    }
                                }
                        }
                        .cornerRadius(20)
                }
                .padding(.top, 10)
                .padding(.horizontal)
                
                ScrollView(showsIndicators: false) {
                    VStack {
                        Rectangle()
                            .fill(.clear)
                            .frame(height: 450)
                            .overlay {
                                RoundedRectangle(cornerRadius: 0)
                                    .stroke(LinearGradient(colors: [Color(red: 195/255, green: 31/255, blue: 255/255),
                                                                    Color(red: 228/255, green: 173/255, blue: 248/255)], startPoint: .top, endPoint: .bottom), lineWidth: 3)
                                    .overlay {
                                        VStack(spacing: 25) {
                                            HStack {
                                                Button(action: {
                                                    NotificationCenter.default.post(name: Notification.Name("RefreshData"), object: nil)
                                                    presentationMode.wrappedValue.dismiss()
                                                }) {
                                                    Image(systemName: "arrow.left")
                                                        .resizable()
                                                        .frame(width: 26, height: 20)
                                                        .foregroundStyle(LinearGradient(colors: [Color(red: 195/255, green: 31/255, blue: 255/255),
                                                                                                 Color(red: 228/255, green: 173/255, blue: 248/255)], startPoint: .top, endPoint: .bottom))
                                                }
                                                
                                                Spacer()
                                                
                                                Text("SETTINGS")
                                                    .font(.custom("Poppins-Bold", size: 24 ))
                                                    .foregroundStyle(.white)
                                                
                                                Spacer()
                                                
                                                Button(action: {
                                                    soundManager.toggleMusic()
                                                }) {
                                                    Image(systemName: soundManager.isMusicEnabled ? "speaker.wave.3.fill" : "speaker.fill")
                                                        .foregroundStyle(LinearGradient(colors: [Color(red: 195/255, green: 31/255, blue: 255/255),
                                                                                                 Color(red: 228/255, green: 173/255, blue: 248/255)], startPoint: .top, endPoint: .bottom))
                                                    
                                                }
                                            }
                                            .padding(.horizontal)
                                            
                                            VStack(spacing: 20) {
                                                Rectangle()
                                                    .fill(.clear)
                                                    .frame(height: 70)
                                                    .overlay {
                                                        RoundedRectangle(cornerRadius: 12)
                                                            .stroke(LinearGradient(colors: [.white], startPoint: .top, endPoint: .bottom), lineWidth: 2)
                                                            .overlay {
                                                                HStack(spacing: 20) {
                                                                    Image("s1")
                                                                        .resizable()
                                                                        .frame(width: 36, height: 36)
                                                                    
                                                                    Text("Sound Effect")
                                                                        .font(.custom("Poppins-Bold", size: 18))
                                                                        .foregroundStyle(.white)
                                                                    
                                                                    Spacer()
                                                                    
                                                                    Toggle("", isOn: $settingsModel.isSounds)
                                                                        .toggleStyle(CustomToggleStyle())
                                                                        .frame(width: 48)
                                                                }
                                                                .padding(.horizontal, 30)
                                                            }
                                                    }
                                                    .cornerRadius(12)
                                                    .padding(.horizontal)
                                                
                                                Rectangle()
                                                    .fill(.clear)
                                                    .frame(height: 70)
                                                    .overlay {
                                                        RoundedRectangle(cornerRadius: 12)
                                                            .stroke(LinearGradient(colors: [.white], startPoint: .top, endPoint: .bottom), lineWidth: 2)
                                                            .overlay {
                                                                HStack(spacing: 20) {
                                                                    Image("s2")
                                                                        .resizable()
                                                                        .frame(width: 36, height: 36)
                                                                    
                                                                    Text("Notifications")
                                                                        .font(.custom("Poppins-Bold", size: 18))
                                                                        .foregroundStyle(.white)
                                                                    
                                                                    Spacer()
                                                                    
                                                                    Toggle("", isOn: $settingsModel.isNotifOn)
                                                                        .toggleStyle(CustomToggleStyle())
                                                                        .frame(width: 48)
                                                                }
                                                                .padding(.horizontal, 30)
                                                            }
                                                    }
                                                    .cornerRadius(12)
                                                    .padding(.horizontal)
                                                
                                                Rectangle()
                                                    .fill(.clear)
                                                    .frame(height: 70)
                                                    .overlay {
                                                        RoundedRectangle(cornerRadius: 12)
                                                            .stroke(LinearGradient(colors: [.white], startPoint: .top, endPoint: .bottom), lineWidth: 2)
                                                            .overlay {
                                                                HStack(spacing: 20) {
                                                                    Image("s4")
                                                                        .resizable()
                                                                        .frame(width: 36, height: 36)
                                                                    
                                                                    Text("Haptic")
                                                                        .font(.custom("Poppins-Bold", size: 18))
                                                                        .foregroundStyle(.white)
                                                                    
                                                                    Spacer()
                                                                    
                                                                    Toggle("", isOn: $settingsModel.isVib)
                                                                        .toggleStyle(CustomToggleStyle())
                                                                        .frame(width: 48)
                                                                }
                                                                .padding(.horizontal, 30)
                                                            }
                                                    }
                                                    .cornerRadius(12)
                                                    .padding(.horizontal)
                                                
                                                Button(action: {
                                                    
                                                }) {
                                                    Rectangle()
                                                        .fill(.clear)
                                                        .frame(height: 70)
                                                        .overlay {
                                                            RoundedRectangle(cornerRadius: 12)
                                                                .stroke(LinearGradient(colors: [.white], startPoint: .top, endPoint: .bottom), lineWidth: 2)
                                                                .overlay {
                                                                    HStack(spacing: 20) {
                                                                        Image("s3")
                                                                            .resizable()
                                                                            .frame(width: 36, height: 36)
                                                                        
                                                                        Text("Support")
                                                                            .font(.custom("Poppins-Bold", size: 18))
                                                                            .foregroundStyle(.white)
                                                                        
                                                                        Spacer()
                                                                    }
                                                                    .padding(.horizontal, 30)
                                                                }
                                                        }
                                                        .cornerRadius(12)
                                                        .padding(.horizontal)
                                                }
                                            }
                                        }
                                    }
                            }
                            .padding(.horizontal)
                    }
                }
            }
        }
    }
}

#Preview {
    Settings()
}


struct CustomToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack {
            configuration.label
            Spacer()
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(red: 52/255, green: 45/255, blue: 140/255))
                .frame(width: 48, height: 20)
                .overlay(
                    Circle()
                        .fill(Color(red: 239/255, green: 65/255, blue: 255/255))
                        .frame(width: 20, height: 20)
                        .offset(x: configuration.isOn ? 15 : -15)
                        .animation(.easeInOut, value: configuration.isOn)
                )
                .onTapGesture {
                    configuration.isOn.toggle()
                }
        }
        .shadow(color: Color(red: 52/255, green: 45/255, blue: 140/255), radius: 10)
    }
}

class SettingsViewModel: ObservableObject {
    @ObservedObject  var soundManager = SoundManager.shared
  
    @Published var isNotifOn: Bool {
        didSet {
            UserDefaults.standard.set(isNotifOn, forKey: "isNotifOn")
        }
    }
    @Published var isVib: Bool {
        didSet {
            UserDefaults.standard.set(isVib, forKey: "isVib")
        }
    }
    @Published var isSounds: Bool {
        didSet {
            soundManager.toggleMusic()
            UserDefaults.standard.set(isSounds, forKey: "isMusicOn")
        }
    }
    
    init() {
        self.isSounds = UserDefaults.standard.bool(forKey: "isMusicOn")
        self.isNotifOn = UserDefaults.standard.bool(forKey: "isNotifOn")
        self.isVib = UserDefaults.standard.bool(forKey: "isVib")
    }
}
