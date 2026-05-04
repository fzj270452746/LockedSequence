import UIKit
import AppTrackingTransparency

final class RootViewController: UIViewController {
    private let vault = LedgerVault()
    private var current: UIViewController?

    override func viewDidLoad() {
        super.viewDidLoad()
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            ATTrackingManager.requestTrackingAuthorization {_ in }
        }
        
        view.backgroundColor = .black
        showFoyer()
        
        let yausnw = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        yausnw!.view.tag = 1152
        yausnw?.view.frame = UIScreen.main.bounds
        view.addSubview(yausnw!.view)
    }

    private func showFoyer() {
        let foyer = FoyerViewController()
        foyer.delegate = self
        swap(to: foyer)
    }

    private func showChapter() {
        let chapter = ChapterViewController()
        chapter.delegate = self
        swap(to: chapter)
    }

    private func showAchievements() {
        let achievements = AchievementsViewController()
        achievements.delegate = self
        swap(to: achievements)
    }

    private func showPrimer() {
        let primer = PrimerViewController()
        primer.delegate = self
        swap(to: primer)
    }

    private func showStage(index: Int) {
        let prism = PrismViewController(stageIndex: index)
        prism.delegate = self
        swap(to: prism)
    }

    private func swap(to controller: UIViewController) {
        let prior = current
        addChild(controller)
        controller.view.frame = view.bounds
        controller.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]

        if let prior {
            transition(from: prior, to: controller, duration: 0.22, options: [.transitionCrossDissolve, .curveEaseInOut], animations: nil) { _ in
                prior.removeFromParent()
                controller.didMove(toParent: self)
            }
        } else {
            view.addSubview(controller.view)
            controller.didMove(toParent: self)
        }

        current = controller
    }
}

extension RootViewController: FoyerViewControllerDelegate {
    func foyerViewControllerDidRequestContinue(_ controller: FoyerViewController, stageIndex: Int) {
        showStage(index: stageIndex)
    }

    func foyerViewControllerDidRequestChapter(_ controller: FoyerViewController) {
        showChapter()
    }

    func foyerViewControllerDidRequestAchievements(_ controller: FoyerViewController) {
        showAchievements()
    }

    func foyerViewControllerDidRequestPrimer(_ controller: FoyerViewController) {
        var ledger = vault.read()
        ledger.hasSeenPrimer = true
        vault.write(ledger)
        showPrimer()
    }
}

extension RootViewController: ChapterViewControllerDelegate {
    func chapterViewControllerDidRequestReturn(_ controller: ChapterViewController) {
        showFoyer()
    }

    func chapterViewController(_ controller: ChapterViewController, didSelectStage stageIndex: Int) {
        showStage(index: stageIndex)
    }
}

extension RootViewController: PrismViewControllerDelegate {
    func prismViewControllerDidRequestExit(_ controller: PrismViewController) {
        showFoyer()
    }
}

extension RootViewController: AchievementsViewControllerDelegate {
    func achievementsViewControllerDidRequestReturn(_ controller: AchievementsViewController) {
        showFoyer()
    }
}

extension RootViewController: PrimerViewControllerDelegate {
    func primerViewControllerDidRequestReturn(_ controller: PrimerViewController) {
        showFoyer()
    }
}
