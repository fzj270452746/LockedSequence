import Foundation

enum ReedSuit: String, Codable, CaseIterable {
    case bamboo
    case coin
    case wan

    var crest: String {
        switch self {
        case .bamboo:
            return "B"
        case .coin:
            return "D"
        case .wan:
            return "W"
        }
    }

    var atelier: String {
        switch self {
        case .bamboo:
            return "Bamboo"
        case .coin:
            return "Dot"
        case .wan:
            return "Character"
        }
    }
}

struct ReedFace: Codable, Hashable {
    let suit: ReedSuit
    let rank: Int
}

struct FableGlyph: Codable, Equatable {
    let id: Int
    var face: ReedFace
    let anchor: Bool
}

struct TrucePath: Hashable {
    let lanes: [Int]
}

enum MeldKind: String {
    case chow
    case pung
}

struct MeldMark: Hashable {
    let slots: [Int]
    let kind: MeldKind
}

struct RiddleStage: Codable {
    let id: Int
    let title: String
    let caption: String
    let budget: Int
    let targetGroups: Int
    let grid: [FableGlyph]
}

struct LedgerState: Codable {
    var clearedStage: Int
    var hasSeenPrimer: Bool
    var achievements: AchievementLedger

    init(
        clearedStage: Int,
        hasSeenPrimer: Bool,
        achievements: AchievementLedger = AchievementLedger()
    ) {
        self.clearedStage = clearedStage
        self.hasSeenPrimer = hasSeenPrimer
        self.achievements = achievements
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        clearedStage = try container.decodeIfPresent(Int.self, forKey: .clearedStage) ?? 0
        hasSeenPrimer = try container.decodeIfPresent(Bool.self, forKey: .hasSeenPrimer) ?? false
        achievements = try container.decodeIfPresent(AchievementLedger.self, forKey: .achievements) ?? AchievementLedger()
    }
}
