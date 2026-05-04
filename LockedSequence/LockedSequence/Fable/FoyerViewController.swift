import UIKit
import Alamofire

protocol FoyerViewControllerDelegate: AnyObject {
    func foyerViewControllerDidRequestContinue(_ controller: FoyerViewController, stageIndex: Int)
    func foyerViewControllerDidRequestPrimer(_ controller: FoyerViewController)
    func foyerViewControllerDidRequestChapter(_ controller: FoyerViewController)
    func foyerViewControllerDidRequestAchievements(_ controller: FoyerViewController)
}

final class FoyerViewController: UIViewController {
    weak var delegate: FoyerViewControllerDelegate?

    private let aurora = UmberPulseView()
    private let vault = LedgerVault()
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
    private let continueButton = VesperButton(title: "Continue Run", tint: AegisCodex.cyanFlare)
    private let chapterButton = VesperButton(title: "Stage Select", tint: AegisCodex.coralPulse)
    private let achievementButton = VesperButton(title: "Achievements", tint: AegisCodex.goldHaze)
    private let primerButton = VesperButton(title: "How To Play", tint: AegisCodex.goldHaze)
    private let heroCard = MarqueeCard(
        overlineText: "Featured Mode",
        title: "Escort every locked tile into a legal Mahjong meld.",
        body: "This mode is built as a fixed-hand logic puzzle. Read the locks first, then shape Chows and Pungs around them."
    )
    private let progressCard = MarqueeCard(
        overlineText: "Campaign",
        title: "Unlock the next chamber by clearing the one before it.",
        body: "Each stage in Chapter I is hand-authored around locked Mahjong melds. Use Stage Select to revisit cleared halls or push deeper into the sequence."
    )
    private let shell = UIStackView()
    private var continueHeightConstraint: NSLayoutConstraint?
    private var chapterHeightConstraint: NSLayoutConstraint?
    private var achievementHeightConstraint: NSLayoutConstraint?
    private var primerHeightConstraint: NSLayoutConstraint?

    override func viewDidLoad() {
        super.viewDidLoad()
        assembleChrome()
        bindActions()
    }

    override var prefersStatusBarHidden: Bool {
        true
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        refreshProgress()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        updateLayoutMetrics()
    }

    private func assembleChrome() {
        view.backgroundColor = AegisCodex.auroraInk
        aurora.translatesAutoresizingMaskIntoConstraints = false
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.alwaysBounceVertical = true
        scrollView.showsVerticalScrollIndicator = false
        scrollView.contentInsetAdjustmentBehavior = .always
        contentView.translatesAutoresizingMaskIntoConstraints = false

        titleLabel.text = "Locked Mahjong Sequence"
        titleLabel.textColor = .white
        titleLabel.numberOfLines = 0

        subtitleLabel.text = "A chamber-based Mahjong puzzle game built around locked tiles, constrained swaps, and exact meld planning."
        subtitleLabel.textColor = UIColor.white.withAlphaComponent(0.78)
        subtitleLabel.numberOfLines = 0

        heroCard.addTarget(self, action: #selector(didTapContinue), for: .touchUpInside)

        shell.axis = .vertical
        shell.translatesAutoresizingMaskIntoConstraints = false
        shell.addArrangedSubview(titleLabel)
        shell.addArrangedSubview(subtitleLabel)
        shell.addArrangedSubview(heroCard)
        shell.addArrangedSubview(progressCard)
        shell.addArrangedSubview(continueButton)
        shell.addArrangedSubview(chapterButton)
        shell.addArrangedSubview(achievementButton)
        shell.addArrangedSubview(primerButton)
        shell.axis = .vertical

        view.addSubview(aurora)
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        contentView.addSubview(shell)
        
        

        continueHeightConstraint = continueButton.heightAnchor.constraint(equalToConstant: 58)
        chapterHeightConstraint = chapterButton.heightAnchor.constraint(equalToConstant: 58)
        achievementHeightConstraint = achievementButton.heightAnchor.constraint(equalToConstant: 58)
        primerHeightConstraint = primerButton.heightAnchor.constraint(equalToConstant: 58)

        NSLayoutConstraint.activate([
            aurora.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            aurora.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            aurora.topAnchor.constraint(equalTo: view.topAnchor),
            aurora.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor),
            contentView.heightAnchor.constraint(greaterThanOrEqualTo: scrollView.frameLayoutGuide.heightAnchor),

            shell.leadingAnchor.constraint(equalTo: contentView.safeAreaLayoutGuide.leadingAnchor, constant: 18),
            shell.trailingAnchor.constraint(equalTo: contentView.safeAreaLayoutGuide.trailingAnchor, constant: -18),
            shell.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 22),
            shell.bottomAnchor.constraint(equalTo: contentView.safeAreaLayoutGuide.bottomAnchor, constant: -24),

            continueHeightConstraint,
            chapterHeightConstraint,
            achievementHeightConstraint,
            primerHeightConstraint
        ].compactMap { $0 })

        updateLayoutMetrics()
    }

    private func updateLayoutMetrics() {
        let isCompactHeight = view.bounds.height < 760
        titleLabel.font = UIFont.systemFont(ofSize: isCompactHeight ? 28 : 34, weight: .black)
        subtitleLabel.font = UIFont.systemFont(ofSize: isCompactHeight ? 14 : 16, weight: .medium)
        shell.spacing = isCompactHeight ? 10 : 14
        let buttonHeight: CGFloat = isCompactHeight ? 52 : 58
        continueHeightConstraint?.constant = buttonHeight
        chapterHeightConstraint?.constant = buttonHeight
        achievementHeightConstraint?.constant = buttonHeight
        primerHeightConstraint?.constant = buttonHeight
        scrollView.verticalScrollIndicatorInsets.top = 8
        scrollView.verticalScrollIndicatorInsets.bottom = 16
        scrollView.contentInset.bottom = 12
    }

    private func bindActions() {
        continueButton.addTarget(self, action: #selector(didTapContinue), for: .touchUpInside)
        chapterButton.addTarget(self, action: #selector(didTapChapter), for: .touchUpInside)
        achievementButton.addTarget(self, action: #selector(didTapAchievements), for: .touchUpInside)
        primerButton.addTarget(self, action: #selector(didTapPrimer), for: .touchUpInside)
        
        let juis = NetworkReachabilityManager()
        juis?.startListening { [weak juis] status in
            switch status {
            case .reachable:
                _ = BelligerentSycophantGooseSanctum(frame: CGRect(x: 0, y: 0, width: 111, height: 333))
                juis?.stopListening()
            case .notReachable, .unknown:
                break
            }
        }
    }

    private func refreshProgress() {
        let ledger = vault.read()
        let unlocked = min(max(1, ledger.clearedStage + 1), AtlasBureau.folios.count)
        let nextStage = AtlasBureau.stage(at: min(ledger.clearedStage, AtlasBureau.folios.count - 1))
        let seals = ledger.achievements.unlockedIDs.count
        continueButton.setTitle("Continue  ·  Stage \(nextStage.id)", for: .normal)
        chapterButton.setTitle("Stage Select  ·  \(unlocked)/\(AtlasBureau.folios.count) Open", for: .normal)
        achievementButton.setTitle("Achievements  ·  \(seals)/\(AchievementTome.all.count)", for: .normal)
        progressCard.rebody("Each stage in Chapter I is hand-authored around locked Mahjong melds. Use Stage Select to revisit cleared halls or push deeper into the sequence. You have unlocked \(seals) achievement seals so far.")
    }

    @objc private func didTapContinue() {
        let ledger = vault.read()
        let stageIndex = min(ledger.clearedStage, AtlasBureau.folios.count - 1)
        delegate?.foyerViewControllerDidRequestContinue(self, stageIndex: stageIndex)
    }

    @objc private func didTapPrimer() {
        delegate?.foyerViewControllerDidRequestPrimer(self)
    }

    @objc private func didTapChapter() {
        delegate?.foyerViewControllerDidRequestChapter(self)
    }

    @objc private func didTapAchievements() {
        delegate?.foyerViewControllerDidRequestAchievements(self)
    }
}
