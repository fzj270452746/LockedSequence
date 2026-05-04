import Foundation

struct AchievementLedger: Codable {
    var unlockedIDs: [String]
    var totalSwaps: Int
    var totalHints: Int
    var totalRestarts: Int

    init(
        unlockedIDs: [String] = [],
        totalSwaps: Int = 0,
        totalHints: Int = 0,
        totalRestarts: Int = 0
    ) {
        self.unlockedIDs = unlockedIDs
        self.totalSwaps = totalSwaps
        self.totalHints = totalHints
        self.totalRestarts = totalRestarts
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        unlockedIDs = try container.decodeIfPresent([String].self, forKey: .unlockedIDs) ?? []
        totalSwaps = try container.decodeIfPresent(Int.self, forKey: .totalSwaps) ?? 0
        totalHints = try container.decodeIfPresent(Int.self, forKey: .totalHints) ?? 0
        totalRestarts = try container.decodeIfPresent(Int.self, forKey: .totalRestarts) ?? 0
    }
}

struct AchievementSeal {
    let id: String
    let title: String
    let body: String
}

enum AchievementTome {
    static let all: [AchievementSeal] = [
        AchievementSeal(id: "first_steps", title: "First Steps", body: "Enter your first Mahjong chamber."),
        AchievementSeal(id: "fifth_gate", title: "Fifth Gate", body: "Reach Stage 5."),
        AchievementSeal(id: "tenth_gate", title: "Tenth Gate", body: "Reach Stage 10."),
        AchievementSeal(id: "twentieth_gate", title: "Twentieth Gate", body: "Reach Stage 20."),
        AchievementSeal(id: "first_swap", title: "Hands in Motion", body: "Make your first tile swap."),
        AchievementSeal(id: "swap_10", title: "Tactician", body: "Make 10 swaps across all runs."),
        AchievementSeal(id: "swap_25", title: "Pattern Reader", body: "Make 25 swaps across all runs."),
        AchievementSeal(id: "swap_50", title: "Grand Arranger", body: "Make 50 swaps across all runs."),
        AchievementSeal(id: "first_hint", title: "Borrowed Sight", body: "Use your first hint."),
        AchievementSeal(id: "hint_5", title: "Crack Seer", body: "Use 5 hints across all runs."),
        AchievementSeal(id: "first_restart", title: "Reset the Hall", body: "Restart a stage for the first time."),
        AchievementSeal(id: "restart_5", title: "Unyielding", body: "Restart stages 5 times."),
        AchievementSeal(id: "first_clear", title: "First Seal Broken", body: "Clear your first stage."),
        AchievementSeal(id: "clear_4", title: "Archive Walker", body: "Clear Stage 4."),
        AchievementSeal(id: "clear_8", title: "Chapter I Complete", body: "Clear Stage 8."),
        AchievementSeal(id: "clear_12", title: "Deep Vault Diver", body: "Clear Stage 12."),
        AchievementSeal(id: "clear_20", title: "Sequence Sovereign", body: "Clear Stage 20."),
        AchievementSeal(id: "clean_hands", title: "Clean Hands", body: "Clear a stage without using a hint."),
        AchievementSeal(id: "unshaken", title: "Unshaken", body: "Clear a stage without restarting."),
        AchievementSeal(id: "last_breath", title: "Last Breath", body: "Clear a stage on your final move.")
    ]

    static let lookup = Dictionary(uniqueKeysWithValues: all.map { ($0.id, $0) })

    static func seal(for id: String) -> AchievementSeal? {
        lookup[id]
    }
}
