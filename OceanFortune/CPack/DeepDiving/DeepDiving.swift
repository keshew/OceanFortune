import SwiftUI

struct DeepDiving: View {
    @State var coin = UserDefaultsManager.shared.coins
    @Environment(\.presentationMode) var presentationMode
    @StateObject var viewModel = DeepDivingCrashModel()
    
    var body: some View {
        ZStack {
            Image("ddbg")
                .resizable()
                .ignoresSafeArea()
            
            VStack {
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
                }
                .padding(.horizontal)
                .padding(.top)
                
                ScrollView(showsIndicators: false) {
                    Text("Deep diving")
                        .font(.custom("Poppins-Bold", size: 38))
                        .foregroundStyle(Color(red: 255/255, green: 236/255, blue: 3/255))
                        .shadow(color: Color(red: 141/255, green: 122/255, blue: 94/255), radius: 0, y: 3)
                        .multilineTextAlignment(.center)
                    
                    HStack {
                        HStack {
                            Image("waves")
                                .resizable()
                                .frame(width: 35, height: 25)
                            
                            Text("\(viewModel.depthMeters)m")
                                .font(.custom("Poppins-Medium", size: 18))
                                .foregroundStyle(.white)
                        }
                        
                        Spacer()
                        
                        Text(String(format: "%.2fx", viewModel.multiplier))
                            .font(.custom("Poppins-Bold", size: 38))
                            .foregroundStyle(Color(red: 255/255, green: 236/255, blue: 3/255))
                            .shadow(color: Color(red: 141/255, green: 122/255, blue: 94/255), radius: 0, y: 3)
                            .multilineTextAlignment(.center)
                        
                        Spacer()
                        
                        HStack {
                            Image("waves")
                                .resizable()
                                .frame(width: 35, height: 25)
                            
                            Text("345m")
                                .font(.custom("Poppins-Medium", size: 18))
                                .foregroundStyle(.white)
                        }
                        .hidden()
                    }
                    .padding(.horizontal)
                    
                    VStack(spacing: 0)  {
                        HStack {
                            Spacer()
                            Image("pressure")
                                .resizable()
                                .frame(width: 150, height: 150)
                        }
                        .padding(.horizontal)
                        
                        HStack {
                            ZStack(alignment: .trailing) {
                                Image("car")
                                    .resizable()
                                    .frame(width: 300, height: 200)
                                    .offset(x: -20)
                                
                                    Image("crash")
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: 200, height: 150)
                                        .opacity(viewModel.isLose ? 1 : 0)
                                        .animation(.easeOut, value: viewModel.isLose)
                             
                            }
                            
                            Spacer()
                        }
                        .padding(.horizontal)
                    }
                    
                    Button(action: {
                        viewModel.betOrCashout()
                    }) {
                        Rectangle()
                            .fill(LinearGradient(colors: [Color(red: 63/255, green: 133/255, blue: 192/255),
                                                          Color(red: 64/255, green: 208/255, blue: 243/255)], startPoint: .top, endPoint: .bottom))
                            .overlay {
                                RoundedRectangle(cornerRadius: 30)
                                    .stroke(.yellow, lineWidth: 4)
                                    .overlay {
                                        Text(viewModel.isRunning ? "CASHOUT" : "BET")
                                            .font(.custom("Poppins-Bold", size: 24))
                                            .foregroundStyle(Color(red: 255/255, green: 236/255, blue: 3/255))
                                            .shadow(color: Color(red: 141/255, green: 122/255, blue: 94/255), radius: 0, y: 3)
                                    }
                            }
                            .frame(width: 315, height: 60)
                            .cornerRadius(30)
                    }
                    
                    Rectangle()
                        .fill(LinearGradient(colors: [Color(red: 187/255, green: 91/255, blue: 60/255),
                                                      Color(red: 236/255, green: 95/255, blue: 49/255)], startPoint: .top, endPoint: .bottom))
                        .overlay {
                            RoundedRectangle(cornerRadius: 30)
                                .stroke(.yellow, lineWidth: 4)
                                .overlay {
                                    Text("WIN: \(viewModel.win)")
                                        .font(.custom("Poppins-Bold", size: 24))
                                        .foregroundStyle(Color(red: 255/255, green: 236/255, blue: 3/255))
                                        .shadow(color: Color(red: 141/255, green: 122/255, blue: 94/255), radius: 0, y: 3)
                                }
                        }
                        .frame(width: 315, height: 60)
                        .cornerRadius(30)
                    
                    HStack {
                        Button(action: {
                            if viewModel.bet >= 100 {
                                viewModel.bet -= 50
                            }
                        }) {
                            ZStack {
                                Circle()
                                    .fill(.yellow)
                                    .frame(width: 40, height: 40)
                                
                                Circle()
                                    .fill(LinearGradient(colors: [Color(red: 187/255, green: 91/255, blue: 60/255),
                                                                  Color(red: 236/255, green: 95/255, blue: 49/255)], startPoint: .top, endPoint: .bottom))
                                    .frame(width: 35, height: 35)
                                
                                VStack(alignment: .leading, spacing: -8) {
                                    Text("-")
                                        .font(.custom("Poppins-Bold", size: 34))
                                        .foregroundStyle(.white)
                                }
                            }
                        }
                        
                        ZStack {
                            Rectangle()
                                .fill(LinearGradient(colors: [Color(red: 255/255, green: 215/255, blue: 0/255),
                                                              Color(red: 255/255, green: 165/255, blue: 0/255)], startPoint: .leading, endPoint: .trailing))
                                .overlay {
                                    RoundedRectangle(cornerRadius: 30)
                                        .stroke(LinearGradient(colors: [Color(red: 187/255, green: 91/255, blue: 60/255),
                                                                        Color(red: 236/255, green: 95/255, blue: 49/255)], startPoint: .top, endPoint: .bottom), lineWidth: 3)
                                }
                                .frame(width: 175, height: 55)
                                .cornerRadius(30)
                            
                            VStack(spacing: -3) {
                                Text("BET")
                                    .font(.custom("Poppins-Bold", size: 14))
                                    .foregroundStyle(.white)
                                
                                Text("\(viewModel.bet)")
                                    .font(.custom("Poppins-Bold", size: 24))
                                    .foregroundStyle(.white)
                            }
                        }
                        
                        Button(action: {
                            if (viewModel.bet + 50) <= viewModel.coin {
                                viewModel.bet += 50
                            }
                        }) {
                            ZStack {
                                Circle()
                                    .fill(.yellow)
                                    .frame(width: 40, height: 40)
                                
                                Circle()
                                    .fill(LinearGradient(colors: [Color(red: 187/255, green: 91/255, blue: 60/255),
                                                                  Color(red: 236/255, green: 95/255, blue: 49/255)], startPoint: .top, endPoint: .bottom))
                                    .frame(width: 35, height: 35)
                                
                                VStack(alignment: .leading, spacing: -8) {
                                    Text("+")
                                        .font(.custom("Poppins-Bold", size: 34))
                                        .foregroundStyle(.white)
                                }
                            }
                        }
                    }
                    .padding(.horizontal)
                }
            }
            
            ZStack {
                if viewModel.win > 0 {
                    Color.yellow.opacity(0.3).ignoresSafeArea()
                    
                    VStack {
                        Text("BIG WIN")
                            .font(.custom("Poppins-Bold", size: 44))
                            .foregroundStyle(Color(red: 255/255, green: 236/255, blue: 3/255))
                            .shadow(color: Color(red: 141/255, green: 122/255, blue: 94/255), radius: 0, y: 3)
                        
                        Text("WIN \(viewModel.win)")
                            .font(.custom("Poppins-Bold", size: 34))
                            .foregroundStyle(Color(red: 255/255, green: 236/255, blue: 3/255))
                            .shadow(color: Color(red: 141/255, green: 122/255, blue: 94/255), radius: 0, y: 3)
                    }
                    .onAppear {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                            withAnimation {
                                viewModel.win = 0
                            }
                        }
                    }
                }
            }
            .animation(.easeOut, value: 1)
            
            ZStack {
                if viewModel.isLose {
                    Color.red.opacity(0.35).ignoresSafeArea()

                    Text("YOU LOSE")
                        .font(.custom("Poppins-Bold", size: 44))
                        .foregroundStyle(Color(red: 255/255, green: 236/255, blue: 3/255))
                        .shadow(color: Color(red: 141/255, green: 122/255, blue: 94/255), radius: 0, y: 3)
                    .onAppear {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                            withAnimation {
                                viewModel.isLose = false
                            }
                        }
                    }
                }
            }
            .animation(.easeOut, value: viewModel.isLose)
        }
    }
}

#Preview {
    DeepDiving()
}

final class DeepDivingCrashModel: ObservableObject {

    @Published var isRunning: Bool = false
    @Published var isLose: Bool = false
    @Published var isCashedOut: Bool = false

    @Published var coin: Int = UserDefaultsManager.shared.coins
    @Published var bet: Int = 50

    @Published var depthMeters: Int = 0
    @Published var multiplier: Double = 1.0
    @Published var win: Int = 0

    private var crashDepth: Int = 0
    private var timer: Timer?

    private let maxDepth = 350
    private let crashMin = 250
    private let crashMax = 350

    private let tick: TimeInterval = 0.05
    private var metersPerTick: Double = 2.0
    private var multiplierPerTick: Double = 0.02

    deinit { stopTimer() }

    func betOrCashout() {
        if isRunning {
            cashout()
        } else {
            startRound()
        }
    }

    func startRound() {
        coin = UserDefaultsManager.shared.coins
        guard coin >= bet else { return }

        isLose = false
        isCashedOut = false
        win = 0
        depthMeters = 0
        multiplier = 1.0

        UserDefaultsManager.shared.onBetPlaced(bet: bet)
        UserDefaultsManager.shared.spendCoins(amount: bet)
        coin = UserDefaultsManager.shared.coins

        crashDepth = Int.random(in: crashMin...crashMax)

        isRunning = true
        startTimer()
    }

    func cashout() {
        guard isRunning else { return }

        let payout = Int(Double(bet) * multiplier)

        win = payout

        UserDefaultsManager.shared.onCashOutUsed()
        UserDefaultsManager.shared.onDeepDivingCashout(pressurePercent: depthMeters)
        UserDefaultsManager.shared.recordWin(amount: payout)
        UserDefaultsManager.shared.onWinComparedToBet(win: payout, bet: bet)

        coin = UserDefaultsManager.shared.coins

        isCashedOut = true
        finishRound()

        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            withAnimation {
                self.win = 0
            }
        }
    }

    private func startTimer() {
        stopTimer()
        timer = Timer.scheduledTimer(withTimeInterval: tick, repeats: true) { [weak self] _ in
            self?.step()
        }
        RunLoop.current.add(timer!, forMode: .common)
    }

    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }

    private func step() {
        guard isRunning else { return }

        let nextDepth = Double(depthMeters) + metersPerTick
        depthMeters = min(Int(nextDepth.rounded(.down)), maxDepth)

        multiplier += multiplierPerTick

        if depthMeters >= crashDepth {
            crash()
        }
    }

    private func crash() {
        guard isRunning else { return }

        win = 0
        isLose = true

        UserDefaultsManager.shared.recordLoss()
        coin = UserDefaultsManager.shared.coins

        finishRound()

        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            withAnimation {
                self.isLose = false
            }
        }
    }

    private func finishRound() {
        isRunning = false
        stopTimer()
    }
}


