import SwiftUI

struct Profile: View {
    @ObservedObject private var soundManager = SoundManager.shared
    @State var coin = UserDefaultsManager.shared.coins
    @Environment(\.presentationMode) var presentationMode
    @StateObject private var udm = UserDefaultsManager.shared

    @State private var showNameAlert = false
    @State private var nameDraft = ""
    
    let gpal = [["m1": "Dashboard"],
                ["m2": "Profile"],
                ["m3": "Crash Game"],
                ["m6": "Slots Game"],
                ["m4": "Settings"],
                ["m5": "Acheievements"]]
    
    private var winRateText: String {
        guard udm.totalGamesPlayed > 0 else { return "0%" }
        let rate = (Double(udm.totalWins) / Double(udm.totalGamesPlayed)) * 100.0
        return String(format: "%.2f%%", rate)
    }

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
                            .frame(height: 400)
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
                                                
                                                Text("PROFILE")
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
                                            
                                            Rectangle()
                                                .fill(Color(red: 12/255, green: 5/255, blue: 86/255).opacity(0.3))
                                                .overlay {
                                                    RoundedRectangle(cornerRadius: 20)
                                                        .stroke(Color(red: 49/255, green: 28/255, blue: 159/255), lineWidth: 3)
                                                        .overlay {
                                                            VStack(spacing: 20) {
                                                                ZStack(alignment: .topTrailing) {
                                                                    VStack(spacing: 5) {
                                                                        Text(udm.userName)
                                                                            .font(.custom("Poppins-Bold", size: 18))
                                                                            .foregroundStyle(.white)

                                                                        Rectangle()
                                                                            .frame(width: 140, height: 1)
                                                                            .foregroundStyle(.white)
                                                                    }

                                                                    Button(action: {
                                                                        nameDraft = udm.userName
                                                                        showNameAlert = true
                                                                    }) {
                                                                        Image(systemName: "pencil")
                                                                            .foregroundStyle(.white)
                                                                    }
                                                                    .offset(x: 5, y: -5)
                                                                }
                                                                .alert("Enter name", isPresented: $showNameAlert) {
                                                                    TextField("Name", text: $nameDraft)

                                                                    Button("Save") {
                                                                        let trimmed = nameDraft.trimmingCharacters(in: .whitespacesAndNewlines)
                                                                        udm.userName = trimmed.isEmpty ? "Username" : trimmed
                                                                    }

                                                                    Button("Cancel", role: .cancel) { }
                                                                }

                                                                
                                                                VStack {
                                                                    HStack {
                                                                        Rectangle()
                                                                            .fill(Color(red: 145/255, green: 19/255, blue: 211/255))
                                                                            .overlay {
                                                                                RoundedRectangle(cornerRadius: 16)
                                                                                    .stroke(Color(red: 210/255, green: 161/255, blue: 237/255), lineWidth: 2)
                                                                                    .overlay {
                                                                                        VStack {
                                                                                            Text("Total Wins")
                                                                                                .font(.custom("Poppins-Bold", size: 14))
                                                                                                .foregroundStyle(.white)
                                                                                            
                                                                                            Text("\(udm.totalWins)")
                                                                                                .font(.custom("Poppins-Bold", size: 32))
                                                                                                .foregroundStyle(.white)
                                                                                        }
                                                                                    }
                                                                            }
                                                                            .frame(height: 105)
                                                                            .cornerRadius(16)
                                                                        
                                                                        Rectangle()
                                                                            .fill(Color(red: 67/255, green: 139/255, blue: 210/255))
                                                                            .overlay {
                                                                                RoundedRectangle(cornerRadius: 16)
                                                                                    .stroke(Color(red: 210/255, green: 161/255, blue: 237/255), lineWidth: 2)
                                                                                    .overlay {
                                                                                        VStack {
                                                                                            Text("Balance")
                                                                                                .font(.custom("Poppins-Bold", size: 14))
                                                                                                .foregroundStyle(.white)
                                                                                            
                                                                                            Text("\(coin)")
                                                                                                .font(.custom("Poppins-Bold", size: 32))
                                                                                                .foregroundStyle(.white)
                                                                                        }
                                                                                    }
                                                                            }
                                                                            .frame(height: 105)
                                                                            .cornerRadius(16)
                                                                    }
                                                                    
                                                                    HStack {
                                                                        Rectangle()
                                                                            .fill(Color(red: 95/255, green: 66/255, blue: 205/255))
                                                                            .overlay {
                                                                                RoundedRectangle(cornerRadius: 16)
                                                                                    .stroke(Color(red: 210/255, green: 161/255, blue: 237/255), lineWidth: 2)
                                                                                    .overlay {
                                                                                        VStack {
                                                                                            Text("Biggest Win")
                                                                                                .font(.custom("Poppins-Bold", size: 14))
                                                                                                .foregroundStyle(.white)
                                                                                            
                                                                                            Text("\(udm.biggestWin)")
                                                                                                .font(.custom("Poppins-Bold", size: 32))
                                                                                                .foregroundStyle(.white)
                                                                                        }
                                                                                    }
                                                                            }
                                                                            .frame(height: 105)
                                                                            .cornerRadius(16)
                                                                        
                                                                        Rectangle()
                                                                            .fill(Color(red: 64/255, green: 148/255, blue: 116/255))
                                                                            .overlay {
                                                                                RoundedRectangle(cornerRadius: 16)
                                                                                    .stroke(Color(red: 210/255, green: 161/255, blue: 237/255), lineWidth: 2)
                                                                                    .overlay {
                                                                                        VStack {
                                                                                            Text("Win Rate")
                                                                                                .font(.custom("Poppins-Bold", size: 14))
                                                                                                .foregroundStyle(.white)
                                                                                            
                                                                                            Text(winRateText)
                                                                                                .font(.custom("Poppins-Bold", size: 32))
                                                                                                .foregroundStyle(.white)
                                                                                        }
                                                                                    }
                                                                            }
                                                                            .frame(height: 105)
                                                                            .cornerRadius(16)
                                                                    }
                                                                }
                                                                .padding(.horizontal)
                                                            }
                                                        }
                                                }
                                                .cornerRadius(20)
                                        }
                                        .padding()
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
    Profile()
}
