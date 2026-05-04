import Foundation

enum AtlasBureau {
    static let folios: [RiddleStage] = {
        let base = seedFolios()
        let escalated = [
            evolve(base[4], id: 9, title: "Sunken Reliquary", caption: "The old lane logic still works, but the locks have migrated into tighter crossings.", budget: 10, targetGroups: 5, anchors: [5, 8, 14, 23, 30], transform: .rotate90),
            evolve(base[5], id: 10, title: "Saffron Switchyard", caption: "Multiple locks now share the same exits. Sequence your pungs before you open the long runs.", budget: 10, targetGroups: 5, anchors: [2, 9, 17, 26, 33], transform: .mirrorHorizontal),
            evolve(base[6], id: 11, title: "Glass Lantern Hall", caption: "Wide lanes hide tighter constraints. Several anchors sit one swap away from stealing each other's final tile.", budget: 11, targetGroups: 6, anchors: [1, 10, 16, 21, 29, 34], transform: .rotate180),
            evolve(base[7], id: 12, title: "Cinder Promenade", caption: "Mirrored families look friendly until the center locks demand opposite tempos.", budget: 11, targetGroups: 6, anchors: [0, 6, 13, 20, 27, 35], transform: .mirrorVertical),
            evolve(base[3], id: 13, title: "Silent Antechamber", caption: "A shorter budget forces you to route the archive cleanly. Waste a move and one lock is stranded.", budget: 9, targetGroups: 4, anchors: [3, 11, 18, 32], transform: .rotate270),
            evolve(base[4], id: 14, title: "Gilded Culvert", caption: "The same tile family now feeds anchors on both flanks. Solve the side pressure before the center.", budget: 9, targetGroups: 5, anchors: [4, 9, 18, 25, 31], transform: .transpose),
            evolve(base[5], id: 15, title: "Kite Observatory", caption: "Every lock is legal only if another lane is resolved first. Read the dependency chain, not the easiest trio.", budget: 10, targetGroups: 5, anchors: [0, 7, 15, 24, 34], transform: .rotate90),
            evolve(base[6], id: 16, title: "Ashen Reservoir", caption: "The keep folds inward. Spare melds still exist, but they no longer sit near the locks that need them.", budget: 10, targetGroups: 6, anchors: [2, 8, 12, 19, 28, 33], transform: .mirrorHorizontal),
            evolve(base[7], id: 17, title: "Auric Cause Hall", caption: "The mirage has been tightened. Several anchors can only be saved by vertical reading through the middle seam.", budget: 10, targetGroups: 6, anchors: [4, 11, 14, 22, 29, 32], transform: .rotate180),
            evolve(base[6], id: 18, title: "Frosted Treasury", caption: "This treasury looks stable, but two valid openings collapse the same future pung. Pick the surviving line.", budget: 9, targetGroups: 6, anchors: [3, 5, 13, 20, 27, 35], transform: .mirrorVertical),
            evolve(base[7], id: 19, title: "Stormglass Vault", caption: "Most obvious swaps are traps. The final locks need the awkward ranks you've been tempted to spend early.", budget: 9, targetGroups: 6, anchors: [1, 9, 17, 18, 26, 34], transform: .rotate270),
            evolve(base[6], id: 20, title: "Final Sealed Ward", caption: "The whole chapter converges here. Tight budget, dense locks, and very little forgiveness if you break the wrong meld.", budget: 8, targetGroups: 6, anchors: [0, 7, 14, 21, 28, 35], transform: .transpose)
        ]

        return base + escalated
    }()

    static func stage(at index: Int) -> RiddleStage {
        folios[min(max(index, 0), folios.count - 1)]
    }

    private static func seedFolios() -> [RiddleStage] {
        [
            RiddleStage(
                id: 1,
                title: "Jade Vestibule",
                caption: "Read the locks first. One careful re-thread will wake the first chamber.",
                budget: 8,
                targetGroups: 3,
                grid: forge([
                    (.coin, 1), (.bamboo, 4), (.wan, 3), (.coin, 6), (.coin, 6), (.coin, 6),
                    (.wan, 4), (.wan, 5), (.wan, 6), (.wan, 1), (.coin, 2), (.coin, 3),
                    (.bamboo, 7), (.bamboo, 8), (.bamboo, 9), (.wan, 7), (.wan, 8), (.wan, 9),
                    (.coin, 4), (.coin, 5), (.coin, 6), (.bamboo, 1), (.bamboo, 2), (.bamboo, 3),
                    (.wan, 1), (.wan, 2), (.wan, 3), (.bamboo, 4), (.bamboo, 4), (.wan, 2),
                    (.coin, 7), (.coin, 8), (.coin, 9), (.bamboo, 5), (.bamboo, 6), (.bamboo, 7)
                ], anchors: [2, 10, 28])
            ),
            RiddleStage(
                id: 2,
                title: "Lacquer Gallery",
                caption: "This floor has two false clusters. Untangle the locks before you chase spare melds.",
                budget: 9,
                targetGroups: 4,
                grid: forge([
                    (.wan, 5), (.coin, 2), (.coin, 3), (.wan, 5), (.coin, 1), (.wan, 5),
                    (.bamboo, 7), (.bamboo, 8), (.bamboo, 9), (.coin, 4), (.coin, 5), (.coin, 6),
                    (.wan, 6), (.wan, 7), (.wan, 8), (.bamboo, 1), (.bamboo, 2), (.bamboo, 3),
                    (.coin, 7), (.coin, 8), (.coin, 9), (.wan, 1), (.coin, 3), (.wan, 3),
                    (.bamboo, 4), (.bamboo, 5), (.bamboo, 6), (.coin, 3), (.wan, 2), (.coin, 3),
                    (.wan, 9), (.wan, 8), (.wan, 7), (.bamboo, 9), (.bamboo, 8), (.bamboo, 7)
                ], anchors: [1, 5, 23, 27])
            ),
            RiddleStage(
                id: 3,
                title: "Moon Court",
                caption: "The center lane is noisy. Clear the clutter around the locks before you cash in the easy runs.",
                budget: 10,
                targetGroups: 5,
                grid: forge([
                    (.wan, 9), (.wan, 8), (.wan, 7), (.coin, 1), (.coin, 2), (.coin, 3),
                    (.wan, 1), (.bamboo, 2), (.bamboo, 2), (.wan, 4), (.wan, 5), (.wan, 6),
                    (.bamboo, 1), (.coin, 8), (.coin, 7), (.wan, 6), (.bamboo, 4), (.bamboo, 5),
                    (.bamboo, 2), (.wan, 2), (.wan, 3), (.coin, 6), (.coin, 5), (.coin, 4),
                    (.bamboo, 9), (.bamboo, 8), (.bamboo, 7), (.bamboo, 3), (.wan, 6), (.wan, 6),
                    (.coin, 4), (.coin, 5), (.coin, 6), (.coin, 9), (.bamboo, 2), (.bamboo, 3)
                ], anchors: [7, 13, 20, 28, 35])
            ),
            RiddleStage(
                id: 4,
                title: "Vermilion Archive",
                caption: "Two anchored trios compete for the same rhythm. Break the wrong loop and the far archive goes silent.",
                budget: 10,
                targetGroups: 4,
                grid: forge([
                    (.coin, 1), (.coin, 2), (.coin, 3), (.wan, 4), (.wan, 5), (.wan, 6),
                    (.bamboo, 4), (.wan, 1), (.bamboo, 4), (.coin, 7), (.coin, 8), (.coin, 9),
                    (.wan, 7), (.wan, 8), (.wan, 9), (.bamboo, 1), (.bamboo, 2), (.bamboo, 3),
                    (.coin, 5), (.coin, 5), (.wan, 9), (.bamboo, 4), (.wan, 2), (.wan, 3),
                    (.bamboo, 7), (.bamboo, 8), (.bamboo, 9), (.coin, 4), (.coin, 5), (.coin, 6),
                    (.coin, 5), (.wan, 9), (.wan, 9), (.bamboo, 5), (.bamboo, 6), (.bamboo, 7)
                ], anchors: [6, 8, 19, 31])
            ),
            RiddleStage(
                id: 5,
                title: "Porcelain Causeway",
                caption: "The causeway only opens when the side locks stop stealing the same tiles.",
                budget: 11,
                targetGroups: 5,
                grid: forge([
                    (.wan, 3), (.wan, 2), (.wan, 1), (.coin, 6), (.coin, 1), (.coin, 1),
                    (.bamboo, 3), (.bamboo, 4), (.bamboo, 5), (.wan, 4), (.wan, 5), (.wan, 6),
                    (.coin, 7), (.bamboo, 2), (.coin, 9), (.bamboo, 7), (.coin, 8), (.bamboo, 9),
                    (.wan, 9), (.wan, 8), (.wan, 7), (.coin, 4), (.coin, 5), (.coin, 1),
                    (.bamboo, 2), (.coin, 8), (.bamboo, 2), (.wan, 1), (.wan, 2), (.wan, 3),
                    (.coin, 9), (.bamboo, 8), (.coin, 7), (.bamboo, 1), (.bamboo, 2), (.bamboo, 3)
                ], anchors: [4, 12, 17, 24, 30])
            ),
            RiddleStage(
                id: 6,
                title: "Obsidian Cloister",
                caption: "One lock wants a pung while another wants a run from the same neighborhood. Route them in sequence.",
                budget: 11,
                targetGroups: 5,
                grid: forge([
                    (.bamboo, 1), (.bamboo, 2), (.bamboo, 7), (.wan, 7), (.wan, 2), (.wan, 9),
                    (.coin, 3), (.coin, 3), (.coin, 3), (.bamboo, 3), (.bamboo, 8), (.bamboo, 9),
                    (.wan, 1), (.wan, 8), (.wan, 3), (.coin, 7), (.coin, 8), (.coin, 9),
                    (.bamboo, 4), (.bamboo, 5), (.bamboo, 6), (.wan, 4), (.wan, 5), (.coin, 4),
                    (.coin, 1), (.coin, 2), (.coin, 3), (.bamboo, 9), (.bamboo, 8), (.bamboo, 7),
                    (.wan, 6), (.wan, 6), (.wan, 6), (.wan, 6), (.coin, 5), (.coin, 6)
                ], anchors: [3, 11, 14, 22, 34])
            ),
            RiddleStage(
                id: 7,
                title: "Celadon Keep",
                caption: "This keep is broad and orderly, but every anchor is slightly off-beat. Fix the cadence before you chase the extras.",
                budget: 12,
                targetGroups: 6,
                grid: forge([
                    (.coin, 1), (.bamboo, 7), (.coin, 3), (.wan, 1), (.wan, 2), (.wan, 3),
                    (.bamboo, 1), (.bamboo, 2), (.bamboo, 3), (.coin, 4), (.wan, 4), (.coin, 6),
                    (.coin, 5), (.wan, 5), (.wan, 6), (.bamboo, 4), (.bamboo, 5), (.bamboo, 6),
                    (.coin, 7), (.coin, 5), (.coin, 9), (.wan, 7), (.wan, 8), (.wan, 9),
                    (.coin, 2), (.bamboo, 8), (.bamboo, 9), (.coin, 8), (.coin, 5), (.coin, 5),
                    (.wan, 9), (.bamboo, 2), (.wan, 9), (.bamboo, 2), (.bamboo, 2), (.wan, 9)
                ], anchors: [0, 9, 13, 20, 25, 29])
            ),
            RiddleStage(
                id: 8,
                title: "Ivory Mirage",
                caption: "Every family is present, but the mirrored locks borrow pieces from each other. Read top to bottom, then unwind.",
                budget: 12,
                targetGroups: 6,
                grid: forge([
                    (.wan, 5), (.wan, 8), (.wan, 7), (.coin, 9), (.coin, 8), (.coin, 7),
                    (.bamboo, 5), (.bamboo, 8), (.bamboo, 7), (.wan, 6), (.wan, 5), (.wan, 4),
                    (.coin, 6), (.coin, 5), (.coin, 4), (.bamboo, 6), (.bamboo, 9), (.bamboo, 4),
                    (.wan, 3), (.wan, 2), (.wan, 1), (.coin, 3), (.bamboo, 4), (.coin, 1),
                    (.bamboo, 3), (.bamboo, 2), (.bamboo, 1), (.wan, 9), (.wan, 5), (.wan, 5),
                    (.coin, 2), (.coin, 2), (.coin, 2), (.bamboo, 4), (.bamboo, 4), (.coin, 2)
                ], anchors: [2, 7, 15, 21, 28, 33])
            )
        ]
    }

    private static func forge(_ raw: [(ReedSuit, Int)], anchors: [Int]) -> [FableGlyph] {
        raw.enumerated().map { offset, pair in
            FableGlyph(
                id: offset,
                face: ReedFace(suit: pair.0, rank: pair.1),
                anchor: anchors.contains(offset)
            )
        }
    }

    private static func evolve(
        _ source: RiddleStage,
        id: Int,
        title: String,
        caption: String,
        budget: Int,
        targetGroups: Int,
        anchors: [Int],
        transform: StageTransform
    ) -> RiddleStage {
        let faces = transform.apply(to: source.grid.map(\.face), edge: AegisCodex.boardEdge)
        return RiddleStage(
            id: id,
            title: title,
            caption: caption,
            budget: budget,
            targetGroups: targetGroups,
            grid: forge(faces.map { ($0.suit, $0.rank) }, anchors: anchors)
        )
    }
}

private enum StageTransform {
    case rotate90
    case rotate180
    case rotate270
    case mirrorHorizontal
    case mirrorVertical
    case transpose

    func apply(to faces: [ReedFace], edge: Int) -> [ReedFace] {
        var output = Array(repeating: faces[0], count: faces.count)

        for index in faces.indices {
            let row = index / edge
            let col = index % edge
            let mapped = destination(row: row, col: col, edge: edge)
            output[mapped.row * edge + mapped.col] = faces[index]
        }

        return output
    }

    private func destination(row: Int, col: Int, edge: Int) -> (row: Int, col: Int) {
        switch self {
        case .rotate90:
            return (col, edge - 1 - row)
        case .rotate180:
            return (edge - 1 - row, edge - 1 - col)
        case .rotate270:
            return (edge - 1 - col, row)
        case .mirrorHorizontal:
            return (row, edge - 1 - col)
        case .mirrorVertical:
            return (edge - 1 - row, col)
        case .transpose:
            return (col, row)
        }
    }
}
