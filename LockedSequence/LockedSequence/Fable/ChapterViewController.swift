import UIKit

protocol ChapterViewControllerDelegate: AnyObject {
    func chapterViewControllerDidRequestReturn(_ controller: ChapterViewController)
    func chapterViewController(_ controller: ChapterViewController, didSelectStage stageIndex: Int)
}

final class ChapterViewController: UIViewController {
    weak var delegate: ChapterViewControllerDelegate?

    private let vault = LedgerVault()
    private let aurora = UmberPulseView()
    private let backButton = VesperButton(title: "Back", tint: UIColor.white)
    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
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

        titleLabel.text = "Chapter I"
        titleLabel.font = UIFont.systemFont(ofSize: 34, weight: .black)
        titleLabel.textColor = .white

        subtitleLabel.text = "Select an unlocked chamber. Each cleared stage opens the next one."
        subtitleLabel.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        subtitleLabel.textColor = UIColor.white.withAlphaComponent(0.76)
        subtitleLabel.numberOfLines = 0

        rail.axis = .vertical
        rail.spacing = 12

        let mast = UIStackView(arrangedSubviews: [titleLabel, subtitleLabel])
        mast.axis = .vertical
        mast.spacing = 6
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
        let unlockedCount = min(max(1, ledger.clearedStage + 1), AtlasBureau.folios.count)

        for index in AtlasBureau.folios.indices {
            let stage = AtlasBureau.folios[index]
            let unlocked = index < unlockedCount
            let banner = StageCardView(
                ordinal: String(format: "%02d", stage.id),
                title: stage.title,
                caption: unlocked ? stage.caption : "Clear the previous chamber to unlock this stage.",
                footnote: "Moves \(stage.budget)  ·  Target \(stage.targetGroups)",
                tint: unlocked ? AegisCodex.coralPulse : UIColor.white.withAlphaComponent(0.18)
            )
            banner.tag = index
            banner.isEnabled = unlocked
            banner.alpha = unlocked ? 1 : 0.55
            banner.addTarget(self, action: #selector(didTapStage(_:)), for: .touchUpInside)
            rail.addArrangedSubview(banner)
            banner.heightAnchor.constraint(equalToConstant: 138).isActive = true
        }
    }

    @objc private func didTapBack() {
        delegate?.chapterViewControllerDidRequestReturn(self)
    }

    @objc private func didTapStage(_ sender: UIControl) {
        delegate?.chapterViewController(self, didSelectStage: sender.tag)
    }
}
