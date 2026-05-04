import Foundation

struct VerdictRune {
    let solved: Bool
    let anchored: Int
    let totalAnchors: Int
    let grouped: Int
    let targetGroups: Int
    let melds: Set<MeldMark>
}

enum VerdictScribe {
    static func inspect(grid: [FableGlyph], edge: Int, targetGroups: Int) -> VerdictRune {
        let anchors = grid.filter(\.anchor)
        let anchorSlots = Set(anchors.map(\.id))
        let candidateMelds = collectMelds(grid: grid, edge: edge)
        let bestLayout = bestLayout(from: candidateMelds, anchorSlots: anchorSlots)
        let anchored = bestLayout.coveredAnchors.count
        let melds = Set(bestLayout.melds)

        let grouped = bestLayout.melds.count
        return VerdictRune(
            solved: anchored == anchors.count && grouped >= targetGroups && !anchors.isEmpty,
            anchored: anchored,
            totalAnchors: anchors.count,
            grouped: grouped,
            targetGroups: targetGroups,
            melds: melds
        )
    }

    private static func pungFits(_ faces: [ReedFace]) -> Bool {
        guard let first = faces.first else { return false }
        return faces.allSatisfy { $0 == first }
    }

    private static func chowFits(_ faces: [ReedFace]) -> Bool {
        guard faces.count == 3 else { return false }
        let suits = Set(faces.map(\.suit))
        guard suits.count == 1 else { return false }
        let ranks = faces.map(\.rank)
        let ascends = ranks[0] + 1 == ranks[1] && ranks[1] + 1 == ranks[2]
        let descends = ranks[0] - 1 == ranks[1] && ranks[1] - 1 == ranks[2]
        return ascends || descends
    }

    private static func index(_ row: Int, _ col: Int, _ edge: Int) -> Int {
        row * edge + col
    }

    private static func horizontalLanes(row: Int, col: Int, edge: Int) -> [[Int]] {
        [
            [index(row, col - 2, edge), index(row, col - 1, edge), index(row, col, edge)],
            [index(row, col - 1, edge), index(row, col, edge), index(row, col + 1, edge)],
            [index(row, col, edge), index(row, col + 1, edge), index(row, col + 2, edge)]
        ]
    }

    private static func verticalLanes(row: Int, col: Int, edge: Int) -> [[Int]] {
        [
            [index(row - 2, col, edge), index(row - 1, col, edge), index(row, col, edge)],
            [index(row - 1, col, edge), index(row, col, edge), index(row + 1, col, edge)],
            [index(row, col, edge), index(row + 1, col, edge), index(row + 2, col, edge)]
        ]
    }

    private static func collectMelds(grid: [FableGlyph], edge: Int) -> [MeldMark] {
        var melds = Set<MeldMark>()

        for row in 0..<edge {
            for col in 0..<edge {
                let lanes = horizontalLanes(row: row, col: col, edge: edge) + verticalLanes(row: row, col: col, edge: edge)

                for lane in lanes {
                    guard lane.allSatisfy({ $0 >= 0 && $0 < grid.count }) else { continue }
                    let faces = lane.map { grid[$0].face }

                    if pungFits(faces) {
                        melds.insert(MeldMark(slots: lane.sorted(), kind: .pung))
                    } else if chowFits(faces) {
                        melds.insert(MeldMark(slots: lane.sorted(), kind: .chow))
                    }
                }
            }
        }

        return Array(melds).sorted { lhs, rhs in
            lhs.slots.lexicographicallyPrecedes(rhs.slots)
        }
    }

    private static func bestLayout(from melds: [MeldMark], anchorSlots: Set<Int>) -> MeldLayout {
        searchLayouts(
            melds,
            index: 0,
            occupied: Set<Int>(),
            chosen: [],
            coveredAnchors: Set<Int>(),
            anchorSlots: anchorSlots,
            totalAnchorCount: anchorSlots.count
        )
    }

    private static func searchLayouts(
        _ melds: [MeldMark],
        index: Int,
        occupied: Set<Int>,
        chosen: [MeldMark],
        coveredAnchors: Set<Int>,
        anchorSlots: Set<Int>,
        totalAnchorCount: Int
    ) -> MeldLayout {
        guard index < melds.count else {
            return MeldLayout(melds: chosen, coveredAnchors: coveredAnchors)
        }

        var best = searchLayouts(
            melds,
            index: index + 1,
            occupied: occupied,
            chosen: chosen,
            coveredAnchors: coveredAnchors,
            anchorSlots: anchorSlots,
            totalAnchorCount: totalAnchorCount
        )

        let meld = melds[index]
        let meldSlots = Set(meld.slots)

        if occupied.isDisjoint(with: meldSlots) {
            let nextCovered = coveredAnchors.union(meldSlots.intersection(anchorSlots))
            let withMeld = searchLayouts(
                melds,
                index: index + 1,
                occupied: occupied.union(meldSlots),
                chosen: chosen + [meld],
                coveredAnchors: nextCovered,
                anchorSlots: anchorSlots,
                totalAnchorCount: totalAnchorCount
            )

            if withMeld.isBetter(than: best, totalAnchorCount: totalAnchorCount) {
                best = withMeld
            }
        }

        return best
    }
}

private struct MeldLayout {
    let melds: [MeldMark]
    let coveredAnchors: Set<Int>

    func isBetter(than other: MeldLayout, totalAnchorCount: Int) -> Bool {
        if coveredAnchors.count != other.coveredAnchors.count {
            return coveredAnchors.count > other.coveredAnchors.count
        }

        let anchorsFullyCovered = coveredAnchors.count == totalAnchorCount
        if melds.count != other.melds.count {
            return anchorsFullyCovered ? melds.count > other.melds.count : melds.count < other.melds.count
        }

        for (lhs, rhs) in zip(melds, other.melds) {
            if lhs.slots != rhs.slots {
                return lhs.slots.lexicographicallyPrecedes(rhs.slots)
            }
        }

        return false
    }
}
