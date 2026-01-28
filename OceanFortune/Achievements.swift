import SwiftUI

struct Achievements: View {
    @ObservedObject private var soundManager = SoundManager.shared
    @State var coin = UserDefaultsManager.shared.coins
    @StateObject var settingsModel =  SettingsViewModel()
    @StateObject var manager = UserDefaultsManager.shared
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
                            .frame(height: 990)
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
                                                
                                                Text("ACHIEVEMENTS")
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
                                            
                                            ForEach(manager.achievs) { mission in
                                                Rectangle()
                                                    .fill(Color(red: 30/255, green: 22/255, blue: 104/255))
                                                    .overlay {
                                                        RoundedRectangle(cornerRadius: 12)
                                                            .stroke(Color(red: 60/255, green: 51/255, blue: 134/255), lineWidth: 2)
                                                            .overlay {
                                                                HStack {
                                                                    VStack(alignment: .leading) {
                                                                        Text(mission.name)
                                                                            .font(.custom("Poppins-Bold", size: 18))
                                                                            .foregroundStyle(LinearGradient(colors: [Color(red: 195/255, green: 31/255, blue: 255/255),
                                                                                                                     Color(red: 228/255, green: 173/255, blue: 248/255)], startPoint: .top, endPoint: .bottom))
                                                                        
                                                                        Text(mission.desc)
                                                                            .font(.custom("Poppins-Regular", size: 9))
                                                                            .foregroundStyle(.white)
                                                                    }
                                                                    
                                                                    Spacer()
                                                                    
                                                                    if mission.isDone {
                                                                        Text("Unlocked")
                                                                            .font(.custom("Poppins-Bold", size: 14))
                                                                            .foregroundStyle(LinearGradient(colors: [Color(red: 195/255, green: 31/255, blue: 255/255),
                                                                                                                     Color(red: 228/255, green: 173/255, blue: 248/255)], startPoint: .top, endPoint: .bottom))
                                                                            .padding(.horizontal, 15)
                                                                            .padding(.vertical, 5)
                                                                            .background(Color(red: 48/255, green: 40/255, blue: 132/255))
                                                                            .cornerRadius(20)
                                                                            .shadow(color: Color(red: 183/255, green: 78/255, blue: 222/255), radius: 5)
                                                                    } else {
                                                                        Text("Locked")
                                                                            .font(.custom("Poppins-Bold", size: 14))
                                                                            .foregroundStyle(.white)
                                                                            .padding(.horizontal, 15)
                                                                            .padding(.vertical, 5)
                                                                            .background(Color(red: 48/255, green: 40/255, blue: 132/255))
                                                                            .cornerRadius(20)
                                                                            .shadow(color: Color(red: 183/255, green: 78/255, blue: 222/255), radius: 5)
                                                                    }
                                                                }
                                                                .padding(.horizontal)
                                                            }
                                                    }
                                                    .frame(height: 70)
                                                    .cornerRadius(12)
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
    }
}

#Preview {
    Achievements()
}
