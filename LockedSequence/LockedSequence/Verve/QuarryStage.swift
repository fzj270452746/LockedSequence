import SpriteKit
import UIKit

protocol QuarryStageDelegate: AnyObject {
    func quarryStage(_ stage: QuarryStage, didRefresh verdict: VerdictRune, remaining: Int)
    func quarryStage(_ stage: QuarryStage, didFinish verdict: VerdictRune, remaining: Int)
    func quarryStage(_ stage: QuarryStage, didFalter message: String)
    func quarryStageDidSpendSwap(_ stage: QuarryStage)
    func quarryStageDidUseHint(_ stage: QuarryStage)
}

final class QuarryStage: SKScene {
    weak var pulseDelegate: QuarryStageDelegate?

    private var currentStage: RiddleStage?
    private var glyphs: [FableGlyph] = []
    private var tileNodes: [Int: SKShapeNode] = [:]
    private var suitNodes: [Int: SKLabelNode] = [:]
    private var rankNodes: [Int: SKLabelNode] = [:]
    private var latch: Int?
    private var remaining = 0

    override func didMove(to view: SKView) {
        scaleMode = .resizeFill
        backgroundColor = .clear
    }

    override func didChangeSize(_ oldSize: CGSize) {
        super.didChangeSize(oldSize)
        guard !glyphs.isEmpty else { return }
        recomposeHall()
    }

    func unveil(stage: RiddleStage) {
        currentStage = stage
        glyphs = stage.grid
        remaining = stage.budget
        latch = nil
        recomposeHall()
        report()
    }

    func rewind() {
        guard let currentStage else { return }
        unveil(stage: currentStage)
    }

    func whisper() {
        pulseDelegate?.quarryStageDidUseHint(self)
        guard let swap = findHint() else {
            pulseDelegate?.quarryStage(self, didFalter: "No clean Mahjong line is opening yet. Break the crowded center first.")
            return
        }

        [swap.0, swap.1].forEach { slot in
            guard let tile = tileNodes[slot] else { return }
            let pulse = SKAction.sequence([.scale(to: 1.07, duration: 0.16), .scale(to: 1.0, duration: 0.16)])
            tile.run(SKAction.repeat(pulse, count: 3))
        }
    }

    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let point = touch.location(in: self)
        guard let tapped = atPoint(point).userData?["slot"] as? Int else {
            latch = nil
            repaintSelection()
            return
        }

        guard !glyphs[tapped].anchor else {
            pulseDelegate?.quarryStage(self, didFalter: "Locked Mahjong tiles cannot be moved.")
            return
        }

        guard let prior = latch else {
            latch = tapped
            repaintSelection()
            return
        }

        guard prior != tapped else {
            latch = nil
            repaintSelection()
            return
        }

        swap(prior, tapped)
    }

    private func paintHall() {
        let base = SKShapeNode(rectOf: size, cornerRadius: 44)
        base.position = CGPoint(x: size.width / 2, y: size.height / 2)
        base.fillColor = UIColor(red: 22 / 255, green: 18 / 255, blue: 30 / 255, alpha: 0.72)
        base.strokeColor = UIColor.white.withAlphaComponent(0.05)
        base.lineWidth = 1
        addChild(base)

        let aura = SKShapeNode(circleOfRadius: min(size.width, size.height) * 0.4)
        aura.position = CGPoint(x: size.width / 2, y: size.height / 2 + 20)
        aura.fillColor = AegisCodex.cyanFlare.withAlphaComponent(0.08)
        aura.strokeColor = .clear
        addChild(aura)
    }

    private func draftBoard() {
        let edge = AegisCodex.boardEdge
        let occupiedRows = max(1, Int(ceil(Double(glyphs.count) / Double(edge))))
        let horizontalSpan = max(0, size.width - 10)
        let verticalSpan = max(0, size.height - 10)
        let cell = min(horizontalSpan / CGFloat(edge), verticalSpan / CGFloat(occupiedRows))
        let boardWidth = cell * CGFloat(edge)
        let boardHeight = cell * CGFloat(occupiedRows)
        let originX = (size.width - boardWidth) / 2
        let originY = (size.height - boardHeight) / 2
        let tileInset = max(2, min(5, cell * 0.055))
        let crestSize = max(16, min(24, cell * 0.26))
        let rankSize = max(28, min(46, cell * 0.52))
        let crestLift = cell * 0.18
        let rankDrop = cell * 0.18

        for tile in glyphs {
            let row = CGFloat(tile.id / edge)
            let col = CGFloat(tile.id % edge)
            let frame = CGRect(
                x: originX + col * cell + tileInset,
                y: size.height - originY - (row + 1) * cell + tileInset,
                width: cell - (tileInset * 2),
                height: cell - (tileInset * 2)
            )

            let shell = SKShapeNode(rect: frame, cornerRadius: min(16, cell * 0.22))
            shell.fillColor = UIColor(red: 250 / 255, green: 247 / 255, blue: 240 / 255, alpha: 1)
            shell.strokeColor = tile.anchor ? AegisCodex.goldHaze : UIColor(red: 128 / 255, green: 75 / 255, blue: 47 / 255, alpha: 1)
            shell.lineWidth = tile.anchor ? 3.2 : 1.4
            shell.userData = ["slot": tile.id]
            addChild(shell)
            tileNodes[tile.id] = shell

            let header = SKLabelNode(fontNamed: "AvenirNext-Heavy")
            header.text = tile.face.suit.crest
            header.fontColor = suitTint(for: tile.face.suit)
            header.fontSize = crestSize
            header.horizontalAlignmentMode = .center
            header.verticalAlignmentMode = .center
            header.position = CGPoint(x: frame.midX, y: frame.midY + crestLift)
            header.userData = ["slot": tile.id]
            addChild(header)
            suitNodes[tile.id] = header

            let rank = SKLabelNode(fontNamed: "TimesNewRomanPS-BoldMT")
            rank.text = "\(tile.face.rank)"
            rank.fontColor = UIColor(red: 48 / 255, green: 39 / 255, blue: 39 / 255, alpha: 1)
            rank.fontSize = tile.anchor ? rankSize + 1 : rankSize
            rank.horizontalAlignmentMode = .center
            rank.verticalAlignmentMode = .center
            rank.position = CGPoint(x: frame.midX, y: frame.midY - rankDrop)
            rank.userData = ["slot": tile.id]
            addChild(rank)
            rankNodes[tile.id] = rank
        }
    }

    private func recomposeHall() {
        removeAllChildren()
        tileNodes.removeAll()
        suitNodes.removeAll()
        rankNodes.removeAll()
        paintHall()
        draftBoard()
        repaintSelection()
    }

    private func suitTint(for suit: ReedSuit) -> UIColor {
        switch suit {
        case .bamboo:
            return UIColor(red: 33 / 255, green: 143 / 255, blue: 73 / 255, alpha: 1)
        case .coin:
            return UIColor(red: 34 / 255, green: 116 / 255, blue: 192 / 255, alpha: 1)
        case .wan:
            return UIColor(red: 178 / 255, green: 49 / 255, blue: 53 / 255, alpha: 1)
        }
    }

    private func swap(_ lhs: Int, _ rhs: Int) {
        guard remaining > 0 else { return }
        let transient = glyphs[lhs].face
        glyphs[lhs].face = glyphs[rhs].face
        glyphs[rhs].face = transient
        remaining -= 1
        pulseDelegate?.quarryStageDidSpendSwap(self)
        latch = nil
        redrawFaces()
        repaintSelection()
        report()
    }

    private func redrawFaces() {
        for tile in glyphs {
            suitNodes[tile.id]?.text = tile.face.suit.crest
            suitNodes[tile.id]?.fontColor = suitTint(for: tile.face.suit)
            rankNodes[tile.id]?.text = "\(tile.face.rank)"
        }
    }

    private func repaintSelection() {
        guard let currentStage else { return }
        let verdict = VerdictScribe.inspect(grid: glyphs, edge: AegisCodex.boardEdge, targetGroups: currentStage.targetGroups)
        for tile in glyphs {
            guard let shell = tileNodes[tile.id] else { continue }
            let chosen = latch == tile.id
            let melded = verdict.melds.contains(where: { $0.slots.contains(tile.id) })

            if chosen {
                shell.fillColor = AegisCodex.cyanFlare.withAlphaComponent(0.32)
                shell.strokeColor = AegisCodex.cyanFlare
                shell.lineWidth = 2.8
            } else if melded {
                shell.fillColor = AegisCodex.coralPulse.withAlphaComponent(0.18)
                shell.strokeColor = AegisCodex.coralPulse
                shell.lineWidth = tile.anchor ? 3.2 : 2.2
            } else if tile.anchor {
                shell.fillColor = UIColor(red: 254 / 255, green: 246 / 255, blue: 214 / 255, alpha: 1)
                shell.strokeColor = AegisCodex.goldHaze
                shell.lineWidth = 3.2
            } else {
                shell.fillColor = UIColor(red: 250 / 255, green: 247 / 255, blue: 240 / 255, alpha: 1)
                shell.strokeColor = UIColor(red: 128 / 255, green: 75 / 255, blue: 47 / 255, alpha: 1)
                shell.lineWidth = 1.4
            }
        }
    }

    private func report() {
        guard let currentStage else { return }
        let verdict = VerdictScribe.inspect(grid: glyphs, edge: AegisCodex.boardEdge, targetGroups: currentStage.targetGroups)
        repaintSelection()
        pulseDelegate?.quarryStage(self, didRefresh: verdict, remaining: remaining)

        if verdict.solved {
            pulseDelegate?.quarryStage(self, didFinish: verdict, remaining: remaining)
        } else if remaining == 0 {
            pulseDelegate?.quarryStage(self, didFalter: "No swaps left. The locked Mahjong tiles still haven't all joined legal melds.")
        }
    }

    private func findHint() -> (Int, Int)? {
        guard let currentStage else { return nil }
        let baseline = VerdictScribe.inspect(grid: glyphs, edge: AegisCodex.boardEdge, targetGroups: currentStage.targetGroups)
        var best: (Int, Int, Int, Int)?

        for lhs in glyphs.indices where !glyphs[lhs].anchor {
            for rhs in glyphs.indices where rhs > lhs && !glyphs[rhs].anchor {
                var probe = glyphs
                let transient = probe[lhs].face
                probe[lhs].face = probe[rhs].face
                probe[rhs].face = transient
                let verdict = VerdictScribe.inspect(grid: probe, edge: AegisCodex.boardEdge, targetGroups: currentStage.targetGroups)
                let score = verdict.anchored * 10 + verdict.grouped
                let baselineScore = baseline.anchored * 10 + baseline.grouped
                guard score > baselineScore else { continue }
                if let best, best.2 * 10 + best.3 >= score { continue }
                best = (lhs, rhs, verdict.anchored, verdict.grouped)
            }
        }

        return best.map { ($0.0, $0.1) }
    }
}
