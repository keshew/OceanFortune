import Foundation
import SwiftUI

// MARK: - Achiev Model

struct Achiev: Codable, Identifiable {
    var id: String { key }
    var key: String
    var reward: Int
    var image: String
    var name: String
    var desc: String
    var goal: Int
    var currentStep: Int

    var isDone: Bool { currentStep >= goal }
}

// MARK: - UserDefaultsManager

final class UserDefaultsManager: ObservableObject {
    static let shared = UserDefaultsManager()

    private let defaults = UserDefaults.standard
    private let achievsKey = "achievs"

    private var isLoading = false

    // MARK: Profile

    @Published var userName: String = "Username" {
        didSet {
            guard !isLoading else { return }
            defaults.set(userName, forKey: "name")
        }
    }

    // MARK: Stats

    @Published var totalWins: Int = 0 {
        didSet {
            guard !isLoading else { return }
            defaults.set(totalWins, forKey: "totalWins")
            updateStatAchievements()
        }
    }

    @Published var totalCoinsEarned: Int = 0 {
        didSet {
            guard !isLoading else { return }
            defaults.set(totalCoinsEarned, forKey: "totalCoinsEarned")
        }
    }

    @Published var currentWinStreak: Int = 0 {
        didSet {
            guard !isLoading else { return }
            defaults.set(currentWinStreak, forKey: "currentWinStreak")
        }
    }

    @Published var totalGamesPlayed: Int = 0 {
        didSet {
            guard !isLoading else { return }
            defaults.set(totalGamesPlayed, forKey: "totalGamesPlayed")
            updateLevel()
            updateStatAchievements()
        }
    }

    @Published private(set) var _coins: Int = 0 {
        didSet {
            guard !isLoading else { return }
            defaults.set(_coins, forKey: "coins")

            let diff = _coins - oldValue
            if diff > 0 {
                totalCoinsEarned += diff
            }

            updateStatAchievements()
        }
    }

    var coins: Int {
        get { _coins }
        set { _coins = newValue }
    }

    @Published var currentLevel: Int = 1 {
        didSet {
            guard !isLoading else { return }
            defaults.set(currentLevel, forKey: "currentLevel")
            updateStatAchievements()
        }
    }

    @Published var currentXP: Int = 0 {
        didSet {
            guard !isLoading else { return }
            defaults.set(currentXP, forKey: "currentXP")
            checkLevelUp()
        }
    }

    @Published var biggestWin: Int = 0 {
        didSet {
            guard !isLoading else { return }
            defaults.set(biggestWin, forKey: "biggestWin")
            updateStatAchievements()
        }
    }

    @Published var instantGamesPlayed: Int = 0 {
        didSet {
            guard !isLoading else { return }
            defaults.set(instantGamesPlayed, forKey: "instantGamesPlayed")
            updateStatAchievements()
        }
    }

    // MARK: Achievements

    @Published var achievs: [Achiev] = []

    // MARK: Init / Load

    private init() {
        loadAllData()
    }

    private func loadAllData() {
        isLoading = true
        defer { isLoading = false }

        userName = defaults.string(forKey: "name") ?? "Username"

        totalWins = defaults.integer(forKey: "totalWins")
        totalCoinsEarned = defaults.integer(forKey: "totalCoinsEarned")
        currentWinStreak = defaults.integer(forKey: "currentWinStreak")
        totalGamesPlayed = defaults.integer(forKey: "totalGamesPlayed")

        biggestWin = defaults.integer(forKey: "biggestWin")
        instantGamesPlayed = defaults.integer(forKey: "instantGamesPlayed")

        _coins = defaults.integer(forKey: "coins")

        let storedLevel = defaults.integer(forKey: "currentLevel")
        currentLevel = storedLevel > 0 ? storedLevel : 1

        currentXP = defaults.integer(forKey: "currentXP")

        loadAchievs()

        updateStatAchievements()
    }

    // MARK: Achiev Storage

    private func saveAchievs() {
        if let data = try? JSONEncoder().encode(achievs) {
            defaults.set(data, forKey: achievsKey)
        }
    }

    private func loadAchievs() {
        if let data = defaults.data(forKey: achievsKey),
           let decoded = try? JSONDecoder().decode([Achiev].self, from: data) {
            achievs = decoded
        } else {
            loadDefaultAchievs()
            saveAchievs()
        }
    }

    private func loadDefaultAchievs() {
        let event = [
            Achiev(key: "first_bet", reward: 5000, image: "", name: "First Dive",
                   desc: "Place your first bet in any game.", goal: 1, currentStep: 0),

            Achiev(key: "cashout_used", reward: 1000, image: "", name: "Safe Exit",
                   desc: "Use the Cash Out button at least once.", goal: 1, currentStep: 0),

            Achiev(key: "plinko_x2", reward: 2000, image: "", name: "Lucky Bounce",
                   desc: "In Ocean Plinko, land the ball on a x2 multiplier or higher.", goal: 1, currentStep: 0),

            Achiev(key: "deep_pressure_80", reward: 3000, image: "", name: "Under Pressure",
                   desc: "In Deep Diving, reach 80%+ pressure and successfully cash out.", goal: 1, currentStep: 0),

            Achiev(key: "slots_wild_win", reward: 5000, image: "", name: "Treasure Finder",
                   desc: "Win with a WILD symbol in Reef of Luck.", goal: 1, currentStep: 0),

            Achiev(key: "win_more_than_bet", reward: 5000, image: "", name: "Small Win",
                   desc: "Win more than your bet in any game.", goal: 1, currentStep: 0)
        ]

        let stat = [
            Achiev(key: "games_played_10", reward: 1000, image: "", name: "Spin Master",
                   desc: "Play 10 games.", goal: 10, currentStep: 0),

            Achiev(key: "biggest_win_500", reward: 1500, image: "", name: "Big Winner",
                   desc: "Win 500+ in a single game.", goal: 500, currentStep: 0),

            Achiev(key: "millionaire", reward: 3000, image: "", name: "Millionaire",
                   desc: "Reach 1,000,000 coins.", goal: 1_000_000, currentStep: 0),

            Achiev(key: "level_20", reward: 3000, image: "", name: "Level 20 Hero",
                   desc: "Reach level 20.", goal: 20, currentStep: 0),

            Achiev(key: "instant_5", reward: 1200, image: "", name: "Instant Fan",
                   desc: "Play 5 instant games.", goal: 5, currentStep: 0)
        ]

        achievs = event + stat
    }


    @discardableResult
    func progressAchiev(_ key: String, by amount: Int = 1) -> String? {
        guard let idx = achievs.firstIndex(where: { $0.key == key }) else { return nil }
        if achievs[idx].isDone { return nil }

        achievs[idx].currentStep = min(achievs[idx].currentStep + amount, achievs[idx].goal)

        saveAchievs()
        objectWillChange.send()

        checkAchievCompletion(for: idx)

        let left = max(0, achievs[idx].goal - achievs[idx].currentStep)
        if left == 0 {
            return "🏆 \(achievs[idx].name) completed!"
        } else {
            return "✅ \(achievs[idx].name): \(achievs[idx].currentStep)/\(achievs[idx].goal) (left \(left))"
        }
    }

    private func setAchievProgress(_ key: String, to value: Int) {
        guard let idx = achievs.firstIndex(where: { $0.key == key }) else { return }

        let clamped = min(value, achievs[idx].goal)
        if achievs[idx].currentStep == clamped { return }

        achievs[idx].currentStep = clamped
        saveAchievs()
        objectWillChange.send()
        checkAchievCompletion(for: idx)
    }

    private func checkAchievCompletion(for index: Int) {
        let achiev = achievs[index]
        let claimedKey = "achiev_\(achiev.key)_claimed"

        if achiev.currentStep >= achiev.goal && !defaults.bool(forKey: claimedKey) {
            coins += achiev.reward
            defaults.set(true, forKey: claimedKey)
            print("🏆 \(achiev.name) unlocked! +\(achiev.reward) coins")
        }
    }


    private func updateStatAchievements() {
        setAchievProgress("games_played_10", to: totalGamesPlayed)
        setAchievProgress("biggest_win_500", to: biggestWin)
        setAchievProgress("millionaire", to: coins)
        setAchievProgress("level_20", to: currentLevel)
        setAchievProgress("instant_5", to: instantGamesPlayed)
    }


    func onBetPlaced(bet: Int) {
        startGame(betAmount: bet)
        _ = progressAchiev("first_bet")
    }

    func onCashOutUsed() {
        _ = progressAchiev("cashout_used")
    }

    func onPlinkoLanded(multiplier: Double) {
        if multiplier >= 2 {
            _ = progressAchiev("plinko_x2")
        }
    }

    func onDeepDivingCashout(pressurePercent: Int) {
        if pressurePercent >= 80 {
            _ = progressAchiev("deep_pressure_80")
        }
    }

    func onSlotsWinWithWild() {
        _ = progressAchiev("slots_wild_win")
    }

    func onWinComparedToBet(win: Int, bet: Int) {
        if win > bet {
            _ = progressAchiev("win_more_than_bet")
        }
    }

    // MARK: Economy / stats methods

    func spendCoins(amount: Int) {
        let currentCoins = defaults.integer(forKey: "coins")
        guard currentCoins >= amount else {
            print("❌ Недостаточно: \(currentCoins) < \(amount)")
            return
        }
        coins = currentCoins - amount
    }

    func startGame(betAmount: Int) {
        totalGamesPlayed += 1
    }

    func recordWin(amount: Int) {
        totalWins += 1
        currentWinStreak += 1
        coins += amount
        biggestWin = max(biggestWin, amount)
    }

    func recordInstantGame() {
        instantGamesPlayed += 1
    }

    func recordLoss() {
        currentWinStreak = 0
    }

    // MARK: Level system

    private func updateLevel() {
        let xpPerGame = 10
        currentXP += xpPerGame
    }

    private func checkLevelUp() {
        let xpForNextLevel = currentLevel * 1000
        if currentXP >= xpForNextLevel {
            currentLevel += 1
            currentXP = 0
        }
    }

    // MARK: Reset

    func resetAllData() {
        let keys = [
            "name", "coins",
            "totalWins", "totalCoinsEarned", "currentWinStreak",
            "totalGamesPlayed", "currentLevel", "currentXP",
            "biggestWin", "instantGamesPlayed",
            achievsKey
        ]
        keys.forEach { defaults.removeObject(forKey: $0) }

        // очистим claimed по key
        achievs.forEach { defaults.removeObject(forKey: "achiev_\($0.key)_claimed") }

        isLoading = true
        defer { isLoading = false }

        userName = "Username"
        totalWins = 0
        totalCoinsEarned = 0
        currentWinStreak = 0
        totalGamesPlayed = 0
        biggestWin = 0
        instantGamesPlayed = 0
        _coins = 5000
        currentLevel = 1
        currentXP = 0

        loadDefaultAchievs()
        saveAchievs()

        objectWillChange.send()
    }
}
