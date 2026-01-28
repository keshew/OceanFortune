import SwiftUI

struct TreasureOfJapan: View {
    @State var coin = UserDefaultsManager.shared.coins
    @Environment(\.presentationMode) var presentationMode
    @StateObject var viewModel = TreasureOfJapanModel()
    @State var showInfo = false
    
    var body: some View {
        ZStack {
            Image("treasureJap")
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
                    
                    Button(action: {
                        showInfo.toggle()
                    }) {
                        Image("info")
                            .resizable()
                            .frame(width: 26, height: 26)
                    }
                }
                .padding(.horizontal)
                .padding(.top)
                
                ScrollView(showsIndicators: false) {
                    Text("TREASURY OF\nJAPAN")
                        .font(.custom("Poppins-Bold", size: 38))
                        .foregroundStyle(Color(red: 255/255, green: 236/255, blue: 3/255))
                        .shadow(color: Color(red: 141/255, green: 122/255, blue: 94/255), radius: 0, y: 3)
                        .multilineTextAlignment(.center)
                    
                    if showInfo {
                        Rectangle()
                            .fill(.black.opacity(0.5))
                            .frame(width: 350, height: 420)
                            .overlay {
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color(red: 96/255, green: 65/255, blue: 236/255), lineWidth: 3)
                                    .overlay {
                                        VStack(spacing: 15) {
                                            ForEach(viewModel.symbolArray, id: \.id) { index in
                                                HStack {
                                                    Image(index.image)
                                                        .resizable()
                                                        .aspectRatio(contentMode: .fit)
                                                        .frame(width: 50, height: 50)
                                                    
                                                    Spacer()
                                                    
                                                    Text("\(index.value)X")
                                                        .font(.custom("Poppins-Bold", size: 24))
                                                        .foregroundStyle(Color(red: 255/255, green: 236/255, blue: 3/255))
                                                        .shadow(color: Color(red: 141/255, green: 122/255, blue: 94/255), radius: 0, y: 3)
                                                }
                                                .padding(.horizontal, 30)
                                            }
                                        }
                                    }
                            }
                            .cornerRadius(20)
                    } else {
                        Rectangle()
                            .fill(.black.opacity(0.5))
                            .frame(width: 350, height: 320)
                            .overlay {
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color(red: 96/255, green: 65/255, blue: 236/255), lineWidth: 3)
                                    .overlay {
                                        ZStack {
                                            VStack {
                                                ForEach(0..<5, id: \.self) { row in
                                                    HStack(spacing: 5) {
                                                        ForEach(0..<5, id: \.self) { col in
                                                            Image(viewModel.slots[row][col])
                                                                .resizable()
                                                                .aspectRatio(contentMode: .fit)
                                                                .frame(width: 50, height: 50)
                                                                .padding(.horizontal, 5)
                                                                .shadow(
                                                                    color: viewModel.winningPositions.contains(where: { $0.row == row && $0.col == col }) ? Color.blue : .clear,
                                                                    radius: viewModel.isSpinning ? 0 : 25
                                                                )
                                                        }
                                                    }
                                                }
                                            }
                                            
                                            HStack(spacing: 63) {
                                                ForEach(0..<4) { index in
                                                    Rectangle()
                                                        .fill(Color(red: 96/255, green: 65/255, blue: 236/255))
                                                        .frame(width: 3, height: 320)
                                                }
                                            }
                                        }
                                    }
                            }
                            .cornerRadius(20)
                        
                        Button(action: {
                            if viewModel.coin >= viewModel.bet {
                                viewModel.spin()
                            }
                        }) {
                            Image("spinses")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 160, height: 100)
                        }
                        .disabled(viewModel.isSpinning)
                        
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
        }
    }
}

#Preview {
    TreasureOfJapan()
}

final class TreasureOfJapanModel: ObservableObject {
    @Published var slots: [[String]] = []

    let allFruits = ["jap1", "jap2", "jap3", "jap4", "jap5", "jap6"]

    @Published var winningPositions: [(row: Int, col: Int)] = []
    @Published var isSpinning = false
    @Published var isStopSpininng = false
    @Published var isWin = false

    @Published var coin = UserDefaultsManager.shared.coins
    @Published var level = UserDefaultsManager.shared.currentLevel

    @Published var bet = 50
    @Published var win = 0

    var spinningTimer: Timer?
    @ObservedObject private var soundManager = SoundManager.shared

    init() {
        resetSlots()
    }

    @Published var betString: String = "5" {
        didSet {
            if let newBet = Int(betString), newBet > 0 {
                bet = newBet
            }
        }
    }

    let symbolArray = [
        Symbol(image: "jap1", value: "200"),
        Symbol(image: "jap2", value: "100"),
        Symbol(image: "jap3", value: "75"),
        Symbol(image: "jap4", value: "50"),
        Symbol(image: "jap5", value: "25"),
        Symbol(image: "jap6", value: "10")
    ]

    func resetSlots() {
        slots = (0..<5).map { _ in
            (0..<5).map { _ in
                allFruits.randomElement()!
            }
        }
    }


    func spin() {
        guard !isSpinning else { return }

        coin = UserDefaultsManager.shared.coins
        guard bet > 0, bet <= coin else {
            print("❌ Not enough coins to spin. bet=\(bet), coin=\(coin)")
            return
        }

        UserDefaultsManager.shared.onBetPlaced(bet: bet)

        UserDefaultsManager.shared.spendCoins(amount: bet)
        coin = UserDefaultsManager.shared.coins

        isWin = false
        isSpinning = true
        win = 0
        winningPositions.removeAll()

        soundManager.playSlot1()
        spinningTimer?.invalidate()

        let rows = 5
        let columns = 5

        for col in 0..<columns {
            let delay = Double(col) * 0.15
            DispatchQueue.main.asyncAfter(deadline: .now() + delay) { [weak self] in
                guard let self else { return }

                var spinCount = 0
                let timer = Timer.scheduledTimer(withTimeInterval: 0.08, repeats: true) { timer in
                    for row in 0..<rows {
                        withAnimation(.spring(response: 0.1, dampingFraction: 1.5, blendDuration: 0)) {
                            self.slots[row][col] = self.allFruits.randomElement()!
                        }
                    }

                    spinCount += 1
                    if spinCount > 15 + col * 2 {
                        timer.invalidate()

                        if col == columns - 1 {
                            self.isSpinning = false
                            self.soundManager.stopSlot()
                            self.checkWin()
                        }
                    }
                }

                RunLoop.current.add(timer, forMode: .common)
            }
        }
    }


    func checkWin() {
        winningPositions = []

        var totalWin = 0
        var maxMultiplier = 0

        let minCounts: [String: Int] = [
            "jap1": 3, "jap2": 3, "jap3": 3,
            "jap4": 3, "jap5": 3, "jap6": 3
        ]

        let multipliers: [String: Int] = [
            "jap1": 200, "jap2": 100, "jap3": 75,
            "jap4": 50,  "jap5": 25,  "jap6": 10
        ]

        checkRows(minCounts: minCounts, multipliers: multipliers, totalWin: &totalWin, maxMultiplier: &maxMultiplier)
        checkColumns(minCounts: minCounts, multipliers: multipliers, totalWin: &totalWin, maxMultiplier: &maxMultiplier)
        checkMainDiagonal(minCounts: minCounts, multipliers: multipliers, totalWin: &totalWin, maxMultiplier: &maxMultiplier)
        checkAntiDiagonal(minCounts: minCounts, multipliers: multipliers, totalWin: &totalWin, maxMultiplier: &maxMultiplier)


        if totalWin > 0 {
            win = totalWin
            isWin = true

            UserDefaultsManager.shared.recordWin(amount: totalWin)

            UserDefaultsManager.shared.onWinComparedToBet(win: totalWin, bet: bet)

            coin = UserDefaultsManager.shared.coins
            level = UserDefaultsManager.shared.currentLevel
        } else {
            isWin = false
            UserDefaultsManager.shared.recordLoss()

            coin = UserDefaultsManager.shared.coins
            level = UserDefaultsManager.shared.currentLevel
        }
    }

    private func checkMainDiagonal(minCounts: [String: Int],
                                   multipliers: [String: Int],
                                   totalWin: inout Int,
                                   maxMultiplier: inout Int) {
        var diagonal: [String] = []
        var positions: [(Int, Int)] = []
        for i in 0..<5 {
            diagonal.append(slots[i][i])
            positions.append((i, i))
        }
        checkLine(diagonal: diagonal,
                  positions: positions,
                  minCounts: minCounts,
                  multipliers: multipliers,
                  totalWin: &totalWin,
                  maxMultiplier: &maxMultiplier)
    }

    private func checkAntiDiagonal(minCounts: [String: Int],
                                   multipliers: [String: Int],
                                   totalWin: inout Int,
                                   maxMultiplier: inout Int) {
        var diagonal: [String] = []
        var positions: [(Int, Int)] = []
        for i in 0..<5 {
            let row = i
            let col = 4 - i
            diagonal.append(slots[row][col])
            positions.append((row, col))
        }
        checkLine(diagonal: diagonal,
                  positions: positions,
                  minCounts: minCounts,
                  multipliers: multipliers,
                  totalWin: &totalWin,
                  maxMultiplier: &maxMultiplier)
    }

    private func checkLine(diagonal: [String],
                           positions: [(row: Int, col: Int)],
                           minCounts: [String: Int],
                           multipliers: [String: Int],
                           totalWin: inout Int,
                           maxMultiplier: inout Int) {
        guard diagonal.count >= 3 else { return }

        var currentSymbol = diagonal[0]
        var count = 1

        for i in 1..<diagonal.count {
            if diagonal[i] == currentSymbol {
                count += 1
            } else {
                if let minCount = minCounts[currentSymbol], count >= minCount {
                    let multiplierValue = multipliers[currentSymbol] ?? 0
                    totalWin += multiplierValue
                    maxMultiplier = max(maxMultiplier, multiplierValue)

                    let startIndex = i - count
                    for j in startIndex..<i {
                        winningPositions.append(positions[j])
                    }
                }
                currentSymbol = diagonal[i]
                count = 1
            }
        }

        if let minCount = minCounts[currentSymbol], count >= minCount {
            let multiplierValue = multipliers[currentSymbol] ?? 0
            totalWin += multiplierValue
            maxMultiplier = max(maxMultiplier, multiplierValue)

            let startIndex = diagonal.count - count
            for j in startIndex..<diagonal.count {
                winningPositions.append(positions[j])
            }
        }
    }

    private func checkRows(minCounts: [String: Int],
                           multipliers: [String: Int],
                           totalWin: inout Int,
                           maxMultiplier: inout Int) {
        for row in 0..<5 {
            let rowContent = slots[row]
            var currentSymbol = rowContent[0]
            var count = 1

            for col in 1..<rowContent.count {
                if rowContent[col] == currentSymbol {
                    count += 1
                } else {
                    if let minCount = minCounts[currentSymbol], count >= minCount {
                        let multiplierValue = multipliers[currentSymbol] ?? 0
                        totalWin += multiplierValue
                        maxMultiplier = max(maxMultiplier, multiplierValue)

                        let startCol = col - count
                        for c in startCol..<col {
                            winningPositions.append((row: row, col: c))
                        }
                    }
                    currentSymbol = rowContent[col]
                    count = 1
                }
            }

            if let minCount = minCounts[currentSymbol], count >= minCount {
                let multiplierValue = multipliers[currentSymbol] ?? 0
                totalWin += multiplierValue
                maxMultiplier = max(maxMultiplier, multiplierValue)

                let startCol = rowContent.count - count
                for c in startCol..<rowContent.count {
                    winningPositions.append((row: row, col: c))
                }
            }
        }
    }

    private func checkColumns(minCounts: [String: Int],
                              multipliers: [String: Int],
                              totalWin: inout Int,
                              maxMultiplier: inout Int) {
        for col in 0..<5 {
            var currentSymbol = slots[0][col]
            var count = 1

            for row in 1..<5 {
                if slots[row][col] == currentSymbol {
                    count += 1
                } else {
                    if let minCount = minCounts[currentSymbol], count >= minCount {
                        let multiplierValue = multipliers[currentSymbol] ?? 0
                        totalWin += multiplierValue
                        maxMultiplier = max(maxMultiplier, multiplierValue)

                        let startRow = row - count
                        for r in startRow..<row {
                            winningPositions.append((row: r, col: col))
                        }
                    }
                    currentSymbol = slots[row][col]
                    count = 1
                }
            }

            // хвост
            if let minCount = minCounts[currentSymbol], count >= minCount {
                let multiplierValue = multipliers[currentSymbol] ?? 0
                totalWin += multiplierValue
                maxMultiplier = max(maxMultiplier, multiplierValue)

                let startRow = 5 - count
                for r in startRow..<5 {
                    winningPositions.append((row: r, col: col))
                }
            }
        }
    }
}
