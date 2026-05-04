import Foundation

final class LedgerVault {
    private let stash = UserDefaults.standard

    func read() -> LedgerState {
        guard
            let raw = stash.data(forKey: AegisCodex.saveGlyph),
            let state = try? JSONDecoder().decode(LedgerState.self, from: raw)
        else {
            return LedgerState(clearedStage: 0, hasSeenPrimer: false)
        }

        return state
    }

    func write(_ state: LedgerState) {
        guard let raw = try? JSONEncoder().encode(state) else { return }
        stash.set(raw, forKey: AegisCodex.saveGlyph)
    }
}
