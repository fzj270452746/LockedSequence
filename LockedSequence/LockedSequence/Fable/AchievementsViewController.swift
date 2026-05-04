import UIKit

protocol AchievementsViewControllerDelegate: AnyObject {
    func achievementsViewControllerDidRequestReturn(_ controller: AchievementsViewController)
}

final class AchievementsViewController: UIViewController {
    weak var delegate: AchievementsViewControllerDelegate?

    private let vault = LedgerVault()
    private let aurora = UmberPulseView()
    private let backButton = VesperButton(title: "Back", tint: UIColor.white)
    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
    private let summaryCard = MarqueeCard(
        overlineText: "Achievement Board",
        title: "Collect all 20 seals.",
        body: "Milestones unlock while you play. Cleared seals are shown in full color, while locked seals remain dimmed until earned."
    )
    private let scroller = UIScrollView()
    private let rail = UIStackView()

    override func viewDidLoad() {
        super.viewDidLoad()
        assembleChrome()
        refillRail()
    }

    override var prefersStatusBarHidden: Bool {
        true
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        refillRail()
    }

    private func assembleChrome() {
        view.backgroundColor = AegisCodex.auroraInk
        aurora.translatesAutoresizingMaskIntoConstraints = false
        backButton.translatesAutoresizingMaskIntoConstraints = false
        scroller.translatesAutoresizingMaskIntoConstraints = false
        rail.translatesAutoresizingMaskIntoConstraints = false

        titleLabel.text = "Achievements"
        titleLabel.font = UIFont.systemFont(ofSize: 34, weight: .black)
        titleLabel.textColor = .white

        subtitleLabel.text = "Track every gameplay milestone, from first swap to full campaign mastery."
        subtitleLabel.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        subtitleLabel.textColor = UIColor.white.withAlphaComponent(0.76)
        subtitleLabel.numberOfLines = 0

        rail.axis = .vertical
        rail.spacing = 12

        let mast = UIStackView(arrangedSubviews: [titleLabel, subtitleLabel, summaryCard])
        mast.axis = .vertical
        mast.spacing = 10
        mast.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(aurora)
        view.addSubview(backButton)
        view.addSubview(mast)
        view.addSubview(scroller)
        scroller.addSubview(rail)

        NSLayoutConstraint.activate([
            aurora.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            aurora.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            aurora.topAnchor.constraint(equalTo: view.topAnchor),
            aurora.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            backButton.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 18),
            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 8),
            backButton.widthAnchor.constraint(equalToConstant: 104),
            backButton.heightAnchor.constraint(equalToConstant: 50),

            mast.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 18),
            mast.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -18),
            mast.topAnchor.constraint(equalTo: backButton.bottomAnchor, constant: 18),

            scroller.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 18),
            scroller.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -18),
            scroller.topAnchor.constraint(equalTo: mast.bottomAnchor, constant: 18),
            scroller.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -12),

            rail.leadingAnchor.constraint(equalTo: scroller.contentLayoutGuide.leadingAnchor),
            rail.trailingAnchor.constraint(equalTo: scroller.contentLayoutGuide.trailingAnchor),
            rail.topAnchor.constraint(equalTo: scroller.contentLayoutGuide.topAnchor),
            rail.bottomAnchor.constraint(equalTo: scroller.contentLayoutGuide.bottomAnchor),
            rail.widthAnchor.constraint(equalTo: scroller.frameLayoutGuide.widthAnchor)
        ])

        backButton.addTarget(self, action: #selector(didTapBack), for: .touchUpInside)
    }

    private func refillRail() {
        rail.arrangedSubviews.forEach {
            rail.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }

        let ledger = vault.read()
        let unlocked = Set(ledger.achievements.unlockedIDs)

        let unlockedCount = AchievementTome.all.filter { unlocked.contains($0.id) }.count
        summaryCard.retitle("Unlocked \(unlockedCount) of \(AchievementTome.all.count) seals.")
        summaryCard.rebody("Seals appear the moment you trigger them during play. Return here anytime to review what is earned and what is still hidden.")

        for (index, seal) in AchievementTome.all.enumerated() {
            let isUnlocked = unlocked.contains(seal.id)
            let banner = StageCardView(
                ordinal: String(format: "%02d", index + 1),
                title: isUnlocked ? seal.title : "Locked Seal",
                caption: isUnlocked ? seal.body : "Keep playing to reveal this achievement.",
                footnote: isUnlocked ? "Unlocked" : "Locked",
                tint: isUnlocked ? AegisCodex.goldHaze : UIColor.white.withAlphaComponent(0.18)
            )
            banner.isEnabled = false
            banner.alpha = isUnlocked ? 1 : 0.52
            rail.addArrangedSubview(banner)
            banner.heightAnchor.constraint(equalToConstant: 132).isActive = true
        }
    }

    @objc private func didTapBack() {
        delegate?.achievementsViewControllerDidRequestReturn(self)
    }
}
