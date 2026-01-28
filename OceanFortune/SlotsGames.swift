import SwiftUI

struct SlotsGames: View {
    @ObservedObject private var soundManager = SoundManager.shared
    @State var coin = UserDefaultsManager.shared.coins
    @State var showAlert = false
    @Environment(\.presentationMode) var presentationMode
    @State var game1 = false
    @State var game2 = false
    @State var game3 = false
    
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
                            .frame(height: 1600)
                            .overlay {
                                RoundedRectangle(cornerRadius: 0)
                                    .stroke(LinearGradient(colors: [Color(red: 195/255, green: 31/255, blue: 255/255),
                                                                    Color(red: 228/255, green: 173/255, blue: 248/255)], startPoint: .top, endPoint: .bottom), lineWidth: 3)
                                    .overlay {
                                        VStack(spacing: 15) {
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
                                                
                                                Text("SLOTS GAMES")
                                                    .font(.custom("Poppins-Bold", size: 20))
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
                                            
                                            ForEach(0..<7, id: \.self) { index in
                                                if index <= 2 {
                                                    Button(action: {
                                                        switch index {
                                                        case 0: game1 = true
                                                        case 1: game2 = true
                                                        case 2: game3 = true
                                                        default: game1 = true
                                                        }
                                                    }) {
                                                        Image("sl\(index + 1)")
                                                            .resizable()
                                                            .aspectRatio(contentMode: .fit)
                                                            .frame(width: 290, height: 200)
                                                    }
                                                } else {
                                                    Button(action: {
                                                        showAlert = true
                                                    }) {
                                                        Image("blocked")
                                                            .resizable()
                                                            .aspectRatio(contentMode: .fit)
                                                            .frame(width: 290, height: 200)
                                                    }
                                                    .alert("Locked", isPresented: $showAlert) {
                                                        Button("OK") {}
                                                    }
                                                }
                                            }
                                        }
                                        .padding(.horizontal)
                                    }
                            }
                            .padding(.horizontal)
                    }
                }
            }
        }
        .onAppear {
            NotificationCenter.default.addObserver(forName: Notification.Name("RefreshData"), object: nil, queue: .main) { _ in
                self.coin = UserDefaultsManager.shared.coins
            }
        }
        .fullScreenCover(isPresented: $game1) {
            ReefOfLuckView()
        }
        .fullScreenCover(isPresented: $game2) {
            TreasuresOfTheNile()
        }
        .fullScreenCover(isPresented: $game3) {
            TreasureOfJapan()
        }
    }
}

#Preview {
    SlotsGames()
}
