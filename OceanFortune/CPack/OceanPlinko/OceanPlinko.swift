import SpriteKit
import SwiftUI
import Combine

final class GameData: ObservableObject {
    @Published var reward: Double = 0.0
    @Published var bet: Int = 50
    @Published var balance: Int = UserDefaultsManager.shared.coins
    @Published var isPlayTapped: Bool = false
    @Published var labels: [String] = ["1x", "1.5x", "2x", "5x", "10x", "5x", "2x", "1.5x", "1x"]

    var createBallPublisher = PassthroughSubject<Void, Never>()

    var win: Double { reward }

    var formattedWin: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 0
        formatter.maximumFractionDigits = 0
        return formatter.string(from: NSNumber(value: win)) ?? "\(Int(win))"
    }

    var formattedBalance: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 0
        formatter.maximumFractionDigits = 0
        return formatter.string(from: NSNumber(value: balance)) ?? "\(balance)"
    }

    func decreaseBet() {
        if bet - 5 >= 5 {
            bet -= 5
        }
    }

    func increaseBet() {
        let newBet = bet + 5
        if newBet <= balance {
            bet = newBet
        }
    }

    func dropBalls() {
        balance = UserDefaultsManager.shared.coins
        guard bet > 0, bet <= balance else { return }

        UserDefaultsManager.shared.onBetPlaced(bet: bet)
        UserDefaultsManager.shared.spendCoins(amount: bet)

        balance = UserDefaultsManager.shared.coins
        reward = 0.0
        isPlayTapped = true
        createBallPublisher.send(())
    }

    func resetGame() {
        bet = 50
        reward = 0
        isPlayTapped = false
        balance = UserDefaultsManager.shared.coins
    }

    func addWin(_ amount: Double) {
        reward += amount
    }

    func finishGame() {
        let payout = Int(reward)

        if payout > 0 {
            UserDefaultsManager.shared.recordWin(amount: payout)
            UserDefaultsManager.shared.onWinComparedToBet(win: payout, bet: bet)
        } else {
            UserDefaultsManager.shared.recordLoss()
        }

        balance = UserDefaultsManager.shared.coins
        reward = 0
        isPlayTapped = false
    }
}

class GameSpriteKit: SKScene, SKPhysicsContactDelegate {
    var game: GameData? {
        didSet {
        }
    }
    
    let ballCategory: UInt32 = 0x1 << 0
    let obstacleCategory: UInt32 = 0x1 << 1
    let ticketCategory: UInt32 = 0x1 << 2
    
    var ballsInPlay: Int = 0
    var ballNodes: [SKSpriteNode] = []
    
    override func didMove(to view: SKView) {
        physicsWorld.contactDelegate = self
        size = UIScreen.main.bounds.size
        backgroundColor = .clear
        
        createObstacles()
        createTickets()
        createInitialBalls()
        
        game?.createBallPublisher.sink { [weak self] in
            self?.launchBalls()
        }.store(in: &cancellables)
    }
    
    var cancellables = Set<AnyCancellable>()
    
    override func update(_ currentTime: TimeInterval) {
        super.update(currentTime)
        
        for (index, ball) in ballNodes.enumerated().reversed() {
            if ball.position.y < 0 || ball.position.x < 0 || ball.position.x > size.width {
                ball.removeFromParent()
                ballNodes.remove(at: index)
                ballsInPlay -= 1
                createBall(atIndex: index)
            }
        }
    }
    
    func createObstacles() {
        let numberOfRows = size.width > 700 ? 7 : 6
        let obstacleSize = CGSize(width: size.width > 700 ? 30 : 12, height: size.width > 700 ? 30 : 20)
        let horizontalSpacing: CGFloat = size.width > 700 ? 50 : 15

        for row in 0..<numberOfRows {
            let countInRow = 13 - row
            let totalWidth = CGFloat(countInRow) * (obstacleSize.width + horizontalSpacing) - horizontalSpacing
            let xOffset = (size.width - totalWidth) / 2 + obstacleSize.width / 2
            let yPosition = (UIScreen.main.bounds.width > 700 ? size.height / 1.35 : size.height / 1.32) - CGFloat(row) * (obstacleSize.height + (UIScreen.main.bounds.width > 700 ? 105 : 80))
            
            for col in 0..<countInRow {
                let obstacle = SKSpriteNode(imageNamed: "obstacle")
                obstacle.size = obstacleSize
                let xPosition = xOffset + CGFloat(col) * (obstacleSize.width + horizontalSpacing)
                obstacle.position = CGPoint(x: xPosition, y: yPosition)
                
                obstacle.physicsBody = SKPhysicsBody(circleOfRadius: obstacleSize.width / 2.0)
                obstacle.physicsBody?.isDynamic = false
                obstacle.physicsBody?.categoryBitMask = obstacleCategory
                obstacle.physicsBody?.contactTestBitMask = ballCategory
                
                addChild(obstacle)
            }
        }
    }

    
    func createTickets() {
        guard let game = self.game else { return }
        let labels = game.labels
        let count = labels.count
        let ticketWidth: CGFloat = size.width > 700 ? 92 : 32
        let horizontalSpacing: CGFloat = 10
        let totalWidth = CGFloat(count) * (ticketWidth + horizontalSpacing) - horizontalSpacing
        let xOffset = (size.width - totalWidth) / 2 + ticketWidth / 2
        let yPosition = size.height / 17.5

        for i in 0..<count {
            let label = SKLabelNode(text: labels[i])
            label.fontName = "PaytoneOne-Regular"
            label.fontSize = size.width > 700 ? 34 : 18
            label.fontColor = UIColor(red: 253/255, green: 255/255, blue: 193/255, alpha: 1)
            label.verticalAlignmentMode = .center
            label.horizontalAlignmentMode = .center
            label.position = CGPoint(x: 0, y: 0)
            label.xScale = size.width > 700 ? 1.2 : 0.7
            label.yScale = 1
            label.name = "ticket_\(i)"


            let backgroundSize = CGSize(width: ticketWidth + 10, height: label.frame.height + 25)
            let backgroundNode = SKShapeNode(rectOf: backgroundSize, cornerRadius: 3)
            let turquoiseColor = UIColor(red: 35/255, green: 212/255, blue: 238/255, alpha: 1.0)
            backgroundNode.fillColor = .clear
            backgroundNode.strokeColor = turquoiseColor
            backgroundNode.lineWidth = 2.0
            backgroundNode.position = CGPoint(x: xOffset + CGFloat(i) * (ticketWidth + horizontalSpacing), y: yPosition)
            backgroundNode.zPosition = label.zPosition - 1

            backgroundNode.physicsBody = SKPhysicsBody(rectangleOf: backgroundSize)
            backgroundNode.physicsBody?.isDynamic = false
            backgroundNode.physicsBody?.categoryBitMask = ticketCategory
            backgroundNode.physicsBody?.contactTestBitMask = ballCategory

            backgroundNode.addChild(label)

            addChild(backgroundNode)
        }
    }
    
    func createInitialBalls() {
        
        ballNodes.forEach { $0.removeFromParent() }
        ballNodes.removeAll()
        ballsInPlay = 0
        
        let ball = SKSpriteNode(imageNamed: "ball")
        ball.size = CGSize(width: size.width > 700 ? 35 : 15, height: size.width > 700 ? 40 : 25)
        ball.position = CGPoint(x: size.width / 2,
                                y: size.height / 1.15)
        ball.physicsBody = SKPhysicsBody(circleOfRadius: ball.size.width / 3)
        ball.physicsBody?.restitution = 0.7
        ball.physicsBody?.friction = 0.0
        ball.physicsBody?.linearDamping = 0.2
        ball.physicsBody?.allowsRotation = true
        ball.physicsBody?.affectedByGravity = false
        ball.physicsBody?.categoryBitMask = ballCategory
        ball.physicsBody?.contactTestBitMask = obstacleCategory | ticketCategory
        ball.physicsBody?.collisionBitMask = obstacleCategory | ticketCategory
        ball.physicsBody?.isDynamic = true
        
        addChild(ball)
        ballNodes.append(ball)
        ballsInPlay += 1
        
    }
    
    func didBegin(_ contact: SKPhysicsContact) {
        guard let game = game else { return }
        
        let ballCategory = self.ballCategory
        let ticketCategory = self.ticketCategory
        
        var ballNode: SKNode?
        var ticketNode: SKNode?
        
        if contact.bodyA.categoryBitMask == ballCategory {
            ballNode = contact.bodyA.node
        } else if contact.bodyB.categoryBitMask == ballCategory {
            ballNode = contact.bodyB.node
        }
        
        if contact.bodyA.categoryBitMask == ticketCategory {
            ticketNode = contact.bodyA.node
        } else if contact.bodyB.categoryBitMask == ticketCategory {
            ticketNode = contact.bodyB.node
        }
        
        guard let ball = ballNode as? SKSpriteNode,
              let ticketBackground = ticketNode as? SKShapeNode else {
            return
        }
        
        guard let ticketLabel = ticketBackground.children.compactMap({ $0 as? SKLabelNode }).first(where: {
            $0.name?.starts(with: "ticket_") == true
        }) else {
            print("Ticket label not found as child of ticket background node")
            return
        }
        
        guard let multiplier = parseMultiplier(from: ticketLabel.text) else {
            print("Failed to parse multiplier from label \(ticketLabel.text ?? "")")
            return
        }
        
        let win = Double(game.bet) * multiplier
        game.addWin(win)
        
        ball.removeFromParent()
        if let index = ballNodes.firstIndex(of: ball) {
            ballNodes.remove(at: index)
        }
        
        ballsInPlay -= 1
        
        createBall(atIndex: 0)
        
        checkBallsStopped()
    }

    
    func createBall(atIndex index: Int) {
        
        let ball = SKSpriteNode(imageNamed: "ball")
        ball.size = CGSize(width: size.width > 700 ? 35 : 15, height: size.width > 700 ? 40 : 25)
        ball.position = CGPoint(x: size.width / 2,
                                y: size.height / 1.15)
        ball.physicsBody = SKPhysicsBody(circleOfRadius: ball.size.width / 3)
        ball.physicsBody?.restitution = 0.7
        ball.physicsBody?.friction = 0.0
        ball.physicsBody?.linearDamping = 0.2
        ball.physicsBody?.allowsRotation = true
        ball.physicsBody?.affectedByGravity = false
        ball.physicsBody?.categoryBitMask = ballCategory
        ball.physicsBody?.contactTestBitMask = obstacleCategory | ticketCategory
        ball.physicsBody?.collisionBitMask = obstacleCategory | ticketCategory
        ball.physicsBody?.isDynamic = true
        
        addChild(ball)
        ballNodes.append(ball)
        ballsInPlay += 1
    }
    
    func launchBalls() {
        for (_, ball) in ballNodes.enumerated() {
            ball.physicsBody?.affectedByGravity = true
            
            let randomXImpulse = CGFloat.random(in: -0.01...0.01)
            
            ball.physicsBody?.applyImpulse(CGVector(dx: randomXImpulse, dy: 0))
        }
    }
    
    private func parseMultiplier(from text: String?) -> Double? {
        guard let text = text?.lowercased().replacingOccurrences(of: "x", with: "") else { return nil }
        return Double(text)
    }
    
    private func checkBallsStopped() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
            guard let self = self, let game = self.game else { return }
            let movingBalls = self.ballNodes.filter {
                guard let body = $0.physicsBody else { return false }
                return body.velocity.dx > 5 || body.velocity.dy > 5
            }
            if movingBalls.isEmpty && game.isPlayTapped {
                game.finishGame()
            }
        }
    }
}


struct OceanPlinko: View {
    @State var coin = UserDefaultsManager.shared.coins
    @Environment(\.presentationMode) var presentationMode
    @StateObject var viewModel = OceanPlinkoModel()
    @StateObject var gameModel = GameData()
    
    var body: some View {
        ZStack {
            Image("ocealPlinkobg")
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
                    Text("Ocean Plinko")
                        .font(.custom("Poppins-Bold", size: 38))
                        .foregroundStyle(Color(red: 255/255, green: 236/255, blue: 3/255))
                        .shadow(color: Color(red: 141/255, green: 122/255, blue: 94/255), radius: 0, y: 3)
                        .multilineTextAlignment(.center)
                    
                    Rectangle()
                        .fill(Color(red: 41/255, green: 58/255, blue: 123/255))
                        .overlay {
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color(red: 182/255, green: 249/255, blue: 255/255), lineWidth: 5)
                                .overlay {
                                    SpriteView(scene: viewModel.createGameScene(gameData: gameModel), options: [.allowsTransparency])
                                        .frame(width: 320, height: 380)
                                }
                        }
                        .frame(width: 350, height: 400)
                        .cornerRadius(20)
                        .padding(.bottom)
                    
                    Button(action: {
                        withAnimation {
                            gameModel.dropBalls()
                        }
                    }) {
                        Rectangle()
                            .fill(LinearGradient(colors: [Color(red: 63/255, green: 133/255, blue: 192/255),
                                                          Color(red: 64/255, green: 208/255, blue: 243/255)], startPoint: .top, endPoint: .bottom))
                            .overlay {
                                RoundedRectangle(cornerRadius: 30)
                                    .stroke(.yellow, lineWidth: 4)
                                    .overlay {
                                        Text("BET")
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
                                    Text("WIN: \(gameModel.formattedWin)")
                                        .font(.custom("Poppins-Bold", size: 24))
                                        .foregroundStyle(Color(red: 255/255, green: 236/255, blue: 3/255))
                                        .shadow(color: Color(red: 141/255, green: 122/255, blue: 94/255), radius: 0, y: 3)
                                }
                        }
                        .frame(width: 315, height: 60)
                        .cornerRadius(30)
                    
                    HStack {
                        Button(action: {
                            gameModel.decreaseBet()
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
                                
                                Text("\(gameModel.bet)")
                                    .font(.custom("Poppins-Bold", size: 24))
                                    .foregroundStyle(.white)
                            }
                        }
                        
                        Button(action: {
                            gameModel.increaseBet()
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
    }
}

#Preview {
    OceanPlinko()
}

final class OceanPlinkoModel: ObservableObject {
    func createGameScene(gameData: GameData) -> GameSpriteKit {
        let scene = GameSpriteKit()
        scene.game  = gameData
        return scene
    }
}

