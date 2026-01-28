import SwiftUI

struct Meny: View {
    @ObservedObject private var soundManager = SoundManager.shared
    @State var coin = UserDefaultsManager.shared.coins
    
    let gpal = [["m2": "Profile"],
                ["m3": "Crash Game"],
                ["m6": "Slots Game"],
                ["m4": "Acheievements"],
                ["m5": "Settings"]]
    
    @State var isProfile = false
    @State var isCrash = false
    @State var isSlots = false
    @State var isSettings = false
    @State var isAchiev = false
    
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
                            .frame(height: 500)
                            .overlay {
                                RoundedRectangle(cornerRadius: 0)
                                    .stroke(LinearGradient(colors: [Color(red: 195/255, green: 31/255, blue: 255/255),
                                                                    Color(red: 228/255, green: 173/255, blue: 248/255)], startPoint: .top, endPoint: .bottom), lineWidth: 3)
                                    .overlay {
                                        VStack(spacing: 25) {
                                            HStack {
                                                Button(action: {
                                                    isSettings = true
                                                }) {
                                                    Image("settings")
                                                        .resizable()
                                                        .frame(width: 26, height: 26)
                                                }
                                                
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
                                            
                                            VStack(spacing: 15) {
                                                ForEach(gpal.indices, id: \.self) { index in
                                                    let dict = gpal[index]
                                                    let firstKey = dict.keys.first ?? "unknown"
                                                    let title = dict[firstKey] ?? "No title"
                                                    
                                                    Button(action: {
                                                        openScreen(for: title)
                                                    }) {
                                                        Rectangle()
                                                            .fill(.clear)
                                                            .frame(height: 70)
                                                            .overlay {
                                                                RoundedRectangle(cornerRadius: 12)
                                                                    .stroke(LinearGradient(colors: [.white], startPoint: .top, endPoint: .bottom), lineWidth: 2)
                                                                    .overlay {
                                                                        HStack(spacing: 20) {
                                                                            Image(firstKey)
                                                                                .resizable()
                                                                                .frame(width: 24, height: 24)
                                                                            Text(title)
                                                                                .foregroundColor(.white)
                                                                            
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
                            }
                            .padding(.horizontal)
                    }
                }
            }
        }
        .fullScreenCover(isPresented: $isProfile) {
            Profile()
        }

        .fullScreenCover(isPresented: $isCrash) {
            CrashGames()
        }

        .fullScreenCover(isPresented: $isSlots) {
            SlotsGames()
        }

        .fullScreenCover(isPresented: $isAchiev) {
            Achievements()
        }

        .fullScreenCover(isPresented: $isSettings) {
            Settings()
        }

    }
    
    private func openScreen(for title: String) {
        switch title {
        case "Profile":
            isProfile = true
        case "Crash Game":
            isCrash = true
        case "Slots Game":
            isSlots = true
        case "Acheievements":
            isAchiev = true
        case "Settings":
            isSettings = true
        default:
            break
        }
    }
}

#Preview {
    Meny()
}
