import UIKit

protocol PrimerViewControllerDelegate: AnyObject {
    func primerViewControllerDidRequestReturn(_ controller: PrimerViewController)
}

final class PrimerViewController: UIViewController {
    weak var delegate: PrimerViewControllerDelegate?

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

    private func assembleChrome() {
        view.backgroundColor = AegisCodex.auroraInk
        aurora.translatesAutoresizingMaskIntoConstraints = false
        backButton.translatesAutoresizingMaskIntoConstraints = false
        scroller.translatesAutoresizingMaskIntoConstraints = false
        rail.translatesAutoresizingMaskIntoConstraints = false

        titleLabel.text = "How To Play"
        titleLabel.font = UIFont.systemFont(ofSize: 34, weight: .black)
        titleLabel.textColor = .white

        subtitleLabel.text = "Locked Mahjong Sequence is a fixed-board puzzle about building legal Mahjong melds around immovable locked tiles."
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

        let cards = [
            (
                "Goal",
                "Escort every locked tile into a legal meld.",
                "A stage is solved only when every locked tile belongs to a valid 3-tile Mahjong group, and the required number of total melds has been reached."
            ),
            (
                "Move Rule",
                "Swap any two unlocked tiles.",
                "Tap one movable tile, then tap another movable tile to swap their faces. Locked tiles cannot be selected or moved."
            ),
            (
                "Valid Melds",
                "Only Chow and Pung count.",
                "A Chow is three consecutive ranks in the same suit. A Pung is three identical tiles. Mixed suits never count as a legal meld."
            ),
            (
                "Locked Tiles",
                "Read the anchors before you spend moves.",
                "Gold-framed tiles are locked. They must end inside legal melds, so plan around them first instead of chasing easy groups elsewhere."
            ),
            (
                "HUD",
                "Watch Moves, Locks, and Melds.",
                "Moves shows the swaps you have left. Locks shows how many locked tiles are already covered by legal melds. Melds shows your completed groups against the stage target."
            ),
            (
                "Hints",
                "Hints point to a stronger swap, not the full solution.",
                "The Hint button highlights a promising pair when one exists. Using hints still counts toward achievement tracking."
            ),
            (
                "Restart",
                "Restart resets the chamber instantly.",
                "If your route collapses, Restart restores the original board and move budget so you can try a cleaner line."
            ),
            (
                "Strategy",
                "Solve the constraints, not the prettiest trio.",
                "Many stages contain tempting groups that steal tiles needed by a locked route. Trace the locked dependencies first, then spend leftover tiles on extra melds."
            )
        ]

        for (index, card) in cards.enumerated() {
            let banner = StageCardView(
                ordinal: String(format: "%02d", index + 1),
                title: card.1,
                caption: card.2,
                footnote: card.0,
                tint: index.isMultiple(of: 2) ? AegisCodex.cyanFlare : AegisCodex.goldHaze
            )
            banner.isEnabled = false
            rail.addArrangedSubview(banner)
            banner.heightAnchor.constraint(equalToConstant: 144).isActive = true
        }
    }

    @objc private func didTapBack() {
        delegate?.primerViewControllerDidRequestReturn(self)
    }
}
