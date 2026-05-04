import SpriteKit
import UIKit

protocol PrismViewControllerDelegate: AnyObject {
    func prismViewControllerDidRequestExit(_ controller: PrismViewController)
}

final class PrismViewController: UIViewController {
    private enum PrimaryAction: Equatable {
        case dismiss
        case advance
    }

    private enum SecondaryAction: Equatable {
        case dismiss
        case restart
    }

    private enum SheetPayload {
        case achievement(AchievementSeal)
        case outcome(title: String, body: String, prime: String, hush: String, primary: PrimaryAction, secondary: SecondaryAction)
    }

    weak var delegate: PrismViewControllerDelegate?
    private let vault = LedgerVault()
    private let aurora = UmberPulseView()
    private let boardView = SKView()
    private let stageBadge = NacreBadge(caption: "Stage")
    private let budgetBadge = NacreBadge(caption: "Moves")
    private let anchorBadge = NacreBadge(caption: "Locks")
    private let meldBadge = NacreBadge(caption: "Melds")
    private let exitButton = VesperButton(title: "Hall", tint: UIColor.white)
    private let hintButton = VesperButton(title: "Hint", tint: AegisCodex.cyanFlare)
    private let resetButton = VesperButton(title: "Restart", tint: AegisCodex.coralPulse)
    private let noteButton = VesperButton(title: "Rules", tint: AegisCodex.goldHaze)
    private let scrim = UIControl()
    private let sheet = AureateSheet()
    private let hudRow = UIStackView()
    private let actionRow = UIStackView()
    private var hudLeadingConstraint: NSLayoutConstraint?
    private var hudTrailingConstraint: NSLayoutConstraint?
    private var hudTopConstraint: NSLayoutConstraint?
    private var hudHeightConstraint: NSLayoutConstraint?
    private var boardLeadingConstraint: NSLayoutConstraint?
    private var boardTrailingConstraint: NSLayoutConstraint?
    private var boardTopConstraint: NSLayoutConstraint?
    private var actionLeadingConstraint: NSLayoutConstraint?
    private var actionTrailingConstraint: NSLayoutConstraint?
    private var actionBottomConstraint: NSLayoutConstraint?
    private var boardBottomConstraint: NSLayoutConstraint?
    private var actionHeightConstraint: NSLayoutConstraint?
    private var badgeHeightConstraints: [NSLayoutConstraint] = []
    private var buttonHeightConstraints: [NSLayoutConstraint] = []

    private lazy var quarry: QuarryStage = {
        let scene = QuarryStage(size: AegisCodex.portraitFloor)
        scene.pulseDelegate = self
        return scene
    }()

    private var ledger = LedgerState(clearedStage: 0, hasSeenPrimer: false)
    private var stageIndex: Int
    private var activeVerdict = VerdictRune(solved: false, anchored: 0, totalAnchors: 0, grouped: 0, targetGroups: 0, melds: [])
    private var hasRecordedClear = false
    private var sheetQueue: [SheetPayload] = []
    private var isPresentingSheet = false
    private var stageUsedHint = false
    private var stageDidRestart = false
    private var currentPrimaryAction: PrimaryAction = .dismiss
    private var currentSecondaryAction: SecondaryAction = .dismiss

    init(stageIndex: Int) {
        self.stageIndex = stageIndex
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        ledger = vault.read()
        stageIndex = min(stageIndex, AtlasBureau.folios.count - 1)
        assembleChrome()
        bindGestures()
        unveilStage()
    }

    override var prefersStatusBarHidden: Bool {
        true
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        updateLayoutMetrics()
        quarry.size = boardView.bounds.size
    }

    private func assembleChrome() {
        view.backgroundColor = AegisCodex.auroraInk
        aurora.translatesAutoresizingMaskIntoConstraints = false
        boardView.translatesAutoresizingMaskIntoConstraints = false
        boardView.backgroundColor = .clear
        boardView.ignoresSiblingOrder = true
        boardView.setContentHuggingPriority(.defaultLow, for: .vertical)
        boardView.setContentCompressionResistancePriority(.defaultLow, for: .vertical)

        hudRow.axis = .horizontal
        hudRow.spacing = 8
        hudRow.distribution = .fillEqually
        hudRow.translatesAutoresizingMaskIntoConstraints = false
        [stageBadge, budgetBadge, anchorBadge, meldBadge].forEach { hudRow.addArrangedSubview($0) }

        [exitButton, hintButton, resetButton, noteButton].forEach { actionRow.addArrangedSubview($0) }
        actionRow.axis = .horizontal
        actionRow.spacing = 10
        actionRow.distribution = .fillEqually
        actionRow.alignment = .fill
        actionRow.setContentCompressionResistancePriority(.required, for: .vertical)
        actionRow.translatesAutoresizingMaskIntoConstraints = false

        scrim.translatesAutoresizingMaskIntoConstraints = false
        scrim.backgroundColor = UIColor.black.withAlphaComponent(0.44)
        scrim.alpha = 0
        scrim.isHidden = true

        sheet.translatesAutoresizingMaskIntoConstraints = false
        sheet.alpha = 0
        sheet.isHidden = true

        view.addSubview(aurora)
        view.addSubview(hudRow)
        view.addSubview(boardView)
        view.addSubview(actionRow)
        view.addSubview(scrim)
        view.addSubview(sheet)

        hudLeadingConstraint = hudRow.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16)
        hudTrailingConstraint = hudRow.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16)
        hudTopConstraint = hudRow.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 6)
        hudHeightConstraint = hudRow.heightAnchor.constraint(equalToConstant: 44)

        boardLeadingConstraint = boardView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16)
        boardTrailingConstraint = boardView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16)
        boardTopConstraint = boardView.topAnchor.constraint(equalTo: hudRow.bottomAnchor, constant: 6)

        actionLeadingConstraint = actionRow.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16)
        actionTrailingConstraint = actionRow.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16)
        actionBottomConstraint = actionRow.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -12)

        boardBottomConstraint = boardView.bottomAnchor.constraint(equalTo: actionRow.topAnchor, constant: -8)

        badgeHeightConstraints = [stageBadge, budgetBadge, anchorBadge, meldBadge].map {
            $0.heightAnchor.constraint(equalToConstant: 44)
        }
        actionHeightConstraint = actionRow.heightAnchor.constraint(equalToConstant: 50)
        buttonHeightConstraints = [exitButton, hintButton, resetButton, noteButton].map {
            $0.heightAnchor.constraint(equalToConstant: 50)
        }

        let baseConstraints = [
            aurora.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            aurora.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            aurora.topAnchor.constraint(equalTo: view.topAnchor),
            aurora.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            hudLeadingConstraint,
            hudTrailingConstraint,
            hudTopConstraint,
            hudHeightConstraint,

            boardLeadingConstraint,
            boardTrailingConstraint,
            boardTopConstraint,

            actionLeadingConstraint,
            actionTrailingConstraint,
            actionBottomConstraint,

            boardBottomConstraint,

            scrim.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrim.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrim.topAnchor.constraint(equalTo: view.topAnchor),
            scrim.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            sheet.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            sheet.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            sheet.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ].compactMap { $0 }
        let actionConstraints = [actionHeightConstraint].compactMap { $0 } + buttonHeightConstraints
        NSLayoutConstraint.activate(baseConstraints + badgeHeightConstraints + actionConstraints)

        boardView.presentScene(quarry)
        updateLayoutMetrics()
    }

    private func updateLayoutMetrics() {
        let isCompactWidth = view.bounds.width < 820
        let sideInset: CGFloat = isCompactWidth ? 12 : 16
        let hudTop: CGFloat = isCompactWidth ? 4 : 6
        let hudHeight: CGFloat = isCompactWidth ? 50 : 44
        let actionHeight: CGFloat = isCompactWidth ? 46 : 50
        let bottomInset: CGFloat = isCompactWidth ? -8 : -12

        hudRow.spacing = isCompactWidth ? 6 : 8
        actionRow.spacing = isCompactWidth ? 8 : 10

        hudLeadingConstraint?.constant = sideInset
        hudTrailingConstraint?.constant = -sideInset
        hudTopConstraint?.constant = hudTop
        hudHeightConstraint?.constant = hudHeight

        boardLeadingConstraint?.constant = sideInset
        boardTrailingConstraint?.constant = -sideInset
        boardTopConstraint?.constant = isCompactWidth ? 4 : 6

        actionLeadingConstraint?.constant = sideInset
        actionTrailingConstraint?.constant = -sideInset
        actionBottomConstraint?.constant = bottomInset
        boardBottomConstraint?.constant = isCompactWidth ? -6 : -8
        actionHeightConstraint?.constant = actionHeight

        badgeHeightConstraints.forEach { $0.constant = hudHeight }
        buttonHeightConstraints.forEach { $0.constant = actionHeight }

        [stageBadge, budgetBadge, anchorBadge, meldBadge].forEach { $0.applyCompactMetrics(isCompactWidth) }
        [exitButton, hintButton, resetButton, noteButton].forEach { $0.applyCompactMetrics(isCompactWidth) }
    }

    private func bindGestures() {
        exitButton.addTarget(self, action: #selector(didTapExit), for: .touchUpInside)
        hintButton.addTarget(self, action: #selector(didTapHint), for: .touchUpInside)
        resetButton.addTarget(self, action: #selector(didTapReset), for: .touchUpInside)
        noteButton.addTarget(self, action: #selector(didTapRules), for: .touchUpInside)
        scrim.addTarget(self, action: #selector(didDismissSheet), for: .touchUpInside)
        sheet.primeButton.addTarget(self, action: #selector(didTapPrimary), for: .touchUpInside)
        sheet.hushButton.addTarget(self, action: #selector(didTapSecondary), for: .touchUpInside)
    }

    private func unveilStage() {
        let stage = AtlasBureau.stage(at: stageIndex)
        hasRecordedClear = ledger.clearedStage > stageIndex
        stageUsedHint = false
        stageDidRestart = false
        stageBadge.inscribe(String(format: "%02d", stage.id))
        quarry.unveil(stage: stage)
        evaluateAchievements(["first_steps"])
        evaluateAchievements(reachedStageAchievementIDs(for: stage.id))
    }

    private func refreshHUD(verdict: VerdictRune, remaining: Int) {
        activeVerdict = verdict
        budgetBadge.inscribe("\(remaining)")
        anchorBadge.inscribe("\(verdict.anchored)/\(verdict.totalAnchors)")
        meldBadge.inscribe("\(verdict.grouped)/\(verdict.targetGroups)")
    }

    private func presentSheet(title: String, body: String, prime: String, hush: String) {
        sheet.titleLabel.text = title
        sheet.bodyLabel.text = body
        sheet.primeButton.setTitle(prime, for: .normal)
        sheet.hushButton.setTitle(hush, for: .normal)
        scrim.isHidden = false
        sheet.isHidden = false
        isPresentingSheet = true

        UIView.animate(withDuration: 0.22) {
            self.scrim.alpha = 1
            self.sheet.alpha = 1
        }
    }

    private func dismissSheet() {
        UIView.animate(withDuration: 0.18, animations: {
            self.scrim.alpha = 0
            self.sheet.alpha = 0
        }, completion: { _ in
            self.scrim.isHidden = true
            self.sheet.isHidden = true
            self.isPresentingSheet = false
            self.presentNextQueuedSheetIfNeeded()
        })
    }

    private func enqueueSheet(_ payload: SheetPayload) {
        sheetQueue.append(payload)
        presentNextQueuedSheetIfNeeded()
    }

    private func presentNextQueuedSheetIfNeeded() {
        guard !isPresentingSheet, let payload = sheetQueue.first else { return }
        sheetQueue.removeFirst()

        switch payload {
        case let .achievement(seal):
            currentPrimaryAction = .dismiss
            currentSecondaryAction = .dismiss
            presentSheet(
                title: "Achievement Unlocked",
                body: "\(seal.title)\n\(seal.body)",
                prime: "Nice",
                hush: "Close"
            )
        case let .outcome(title, body, prime, hush, primary, secondary):
            currentPrimaryAction = primary
            currentSecondaryAction = secondary
            presentSheet(title: title, body: body, prime: prime, hush: hush)
        }
    }

    private func advanceStage() {
        recordStageClearIfNeeded()
        stageIndex = min(stageIndex + 1, AtlasBureau.folios.count - 1)
        unveilStage()
    }

    private func recordStageClearIfNeeded() {
        guard !hasRecordedClear else { return }
        ledger.clearedStage = max(ledger.clearedStage, stageIndex + 1)
        vault.write(ledger)
        hasRecordedClear = true
    }

    private func evaluateAchievements(_ ids: [String]) {
        let validIDs = ids.filter { AchievementTome.seal(for: $0) != nil }
        let freshIDs = validIDs.filter { !ledger.achievements.unlockedIDs.contains($0) }
        guard !freshIDs.isEmpty else { return }

        ledger.achievements.unlockedIDs.append(contentsOf: freshIDs)
        vault.write(ledger)

        for id in freshIDs {
            guard let seal = AchievementTome.seal(for: id) else { continue }
            enqueueSheet(.achievement(seal))
        }
    }

    private func reachedStageAchievementIDs(for stageID: Int) -> [String] {
        var ids: [String] = []

        if stageID >= 5 {
            ids.append("fifth_gate")
        }
        if stageID >= 10 {
            ids.append("tenth_gate")
        }
        if stageID >= 20 {
            ids.append("twentieth_gate")
        }

        return ids
    }

    private func unlockedForCounter(prefix: String, count: Int, thresholds: [Int]) -> [String] {
        thresholds.compactMap { threshold in
            count >= threshold ? "\(prefix)_\(threshold)" : nil
        }
    }

    private func handleStageClearAchievements(remaining: Int) {
        let clearedStageID = stageIndex + 1
        var ids = ["first_clear", "clear_\(clearedStageID)"]

        if !stageUsedHint {
            ids.append("clean_hands")
        }
        if !stageDidRestart {
            ids.append("unshaken")
        }
        if remaining == 0 {
            ids.append("last_breath")
        }

        switch clearedStageID {
        case 8:
            ids.append("clear_8")
        case 12:
            ids.append("clear_12")
        case 20:
            ids.append("clear_20")
        default:
            break
        }

        evaluateAchievements(ids)
    }

    @objc private func didTapHint() {
        quarry.whisper()
    }

    @objc private func didTapExit() {
        delegate?.prismViewControllerDidRequestExit(self)
    }

    @objc private func didTapReset() {
        stageDidRestart = true
        ledger.achievements.totalRestarts += 1
        vault.write(ledger)
        evaluateAchievements(["first_restart"] + unlockedForCounter(prefix: "restart", count: ledger.achievements.totalRestarts, thresholds: [5]))
        quarry.rewind()
    }

    @objc private func didTapRules() {
        currentPrimaryAction = .dismiss
        currentSecondaryAction = .restart
        presentSheet(
            title: "Mahjong Rule",
            body: "Swap two unlocked tiles. Every locked tile must become part of a legal Mahjong meld. A legal meld is either a Chow with the same suit in sequence, or a Pung with three identical tiles. Some chambers also require extra finished melds beyond the locked set.",
            prime: "Back",
            hush: "Restart"
        )
    }

    @objc private func didDismissSheet() {
        dismissSheet()
    }

    @objc private func didTapPrimary() {
        switch currentPrimaryAction {
        case .advance:
            dismissSheet()
            advanceStage()
        case .dismiss:
            dismissSheet()
        }
    }

    @objc private func didTapSecondary() {
        dismissSheet()
        if currentSecondaryAction == .restart {
            didTapReset()
        }
    }
}

extension PrismViewController: QuarryStageDelegate {
    func quarryStage(_ stage: QuarryStage, didRefresh verdict: VerdictRune, remaining: Int) {
        refreshHUD(verdict: verdict, remaining: remaining)
    }

    func quarryStage(_ stage: QuarryStage, didFinish verdict: VerdictRune, remaining: Int) {
        recordStageClearIfNeeded()
        handleStageClearAchievements(remaining: remaining)
        enqueueSheet(.outcome(
            title: stageIndex + 1 >= AtlasBureau.folios.count ? "Hall Cleared" : "Meld Complete",
            body: stageIndex + 1 >= AtlasBureau.folios.count
                ? "All current Mahjong chambers are solved. The locked tiles have all been escorted into valid melds. You can revisit earlier halls from the foyer and optimize your solutions."
                : "Every locked tile is now inside a legal Mahjong meld. Proceed to the next chamber.",
            prime: stageIndex + 1 >= AtlasBureau.folios.count ? "Replay" : "Next Stage",
            hush: "Restart",
            primary: .advance,
            secondary: .restart
        ))
    }

    func quarryStage(_ stage: QuarryStage, didFalter message: String) {
        if activeVerdict.solved { return }
        enqueueSheet(.outcome(title: "Dead Hand", body: message, prime: "Back", hush: "Restart", primary: .dismiss, secondary: .restart))
    }

    func quarryStageDidSpendSwap(_ stage: QuarryStage) {
        ledger.achievements.totalSwaps += 1
        vault.write(ledger)
        let ids = ["first_swap"] + unlockedForCounter(prefix: "swap", count: ledger.achievements.totalSwaps, thresholds: [10, 25, 50])
        evaluateAchievements(ids)
    }

    func quarryStageDidUseHint(_ stage: QuarryStage) {
        stageUsedHint = true
        ledger.achievements.totalHints += 1
        vault.write(ledger)
        let ids = ["first_hint"] + unlockedForCounter(prefix: "hint", count: ledger.achievements.totalHints, thresholds: [5])
        evaluateAchievements(ids)
    }
}
