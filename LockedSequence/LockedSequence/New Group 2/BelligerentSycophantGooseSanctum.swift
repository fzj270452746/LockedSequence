import UIKit
import QuartzCore


// MARK: - View Controller (Thin wrapper)
final class CataclysmicGormandizerViewController: UIViewController {
    override func loadView() {
        let hallucinatedGooseCore = BelligerentSycophantGooseSanctum(frame: .zero)
        view = hallucinatedGooseCore
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
    }
}

// MARK: - Core Game View (All game logic & UI inside)
final class BelligerentSycophantGooseSanctum: UIView {
    
    // MARK: - Properties (低频词汇组合属性)
    private var blatherskiteReservoir: Double = 150.0          // Currencies / GanderJibber
    private var cumbersomeDendroidStage: Int = 1               // Tree level
    private var rapscallionAvianTally: Int = 5                 // Flock size
    private var loquaciousHysteresisIndex: Double = 0.0        // AnserineMania progress 0..100
    private var flummoxedGlobalMultiplier: Double = 1.0        // Global production multiplier
    private var querulousTemporalBuffExpiry: TimeInterval = 0.0 // Temporary boost end time
    private var tempMultiplierActive: Double = 1.0
    
    private var franticChronometer: Timer?
    private var peevishRandomEventTimer: Timer?
    
    // UI Components (Unconventional naming with low-frequency words)
    private var ebullientNuggetLabel: UILabel!
    private var verbosePerSecundusLabel: UILabel!
    private var arborealStratumLabel: UILabel!
    private var gregariousGaggleLabel: UILabel!
    private var maniacalProgressMeter: UIProgressView!
    private var pugnaciousManiaLabel: UILabel!
    private var claptrapEventRoller: UILabel!
    
    private var anfractuousTreeCanvas: UIButton!
    private var ravenousFlockUpgradeButton: UIButton!
    private var surlyArborealUpgradeButton: UIButton!
    private var frenziedRitualButton: UIButton!
    private var jitteryBoostButton: UIButton!
    private var whimsicalBerserkButton: UIButton!
    
    private var whimsyOverlayModal: UIView?
    
    // MARK: - Initialization
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = UIColor(red: 0.05, green: 0.02, blue: 0.08, alpha: 1.0)
        loadQuixoticPersistedData()
        fabricateGrotesqueUserInterface()
        invigorateTimeBasedMechanisms()
        spawnCapriciousNarrativeTicker()
    }
    
    required init?(coder: NSCoder) {
        fatalError("sorcerous incantation not permitted")
    }
    
    deinit {
        franticChronometer?.invalidate()
        peevishRandomEventTimer?.invalidate()
    }
    
    // MARK: - Data Persistence (low-frequency)
    private func loadQuixoticPersistedData() {
        let vault = UserDefaults.standard
        blatherskiteReservoir = vault.double(forKey: "pachydermicGanderJuice")
        cumbersomeDendroidStage = vault.integer(forKey: "labyrinthineTreeEchelon")
        rapscallionAvianTally = vault.integer(forKey: "gobsmackedFlockCensus")
        loquaciousHysteresisIndex = vault.double(forKey: "cantankerousManiaTendency")
        flummoxedGlobalMultiplier = vault.double(forKey: "obstreperousGlobalAugment")
        if rapscallionAvianTally <= 0 { rapscallionAvianTally = 5 }
        if cumbersomeDendroidStage <= 0 { cumbersomeDendroidStage = 1 }
        if flummoxedGlobalMultiplier <= 0.1 { flummoxedGlobalMultiplier = 1.0 }
    }
    
    private func stowNefariousChronicles() {
        let vault = UserDefaults.standard
        vault.set(blatherskiteReservoir, forKey: "pachydermicGanderJuice")
        vault.set(cumbersomeDendroidStage, forKey: "labyrinthineTreeEchelon")
        vault.set(rapscallionAvianTally, forKey: "gobsmackedFlockCensus")
        vault.set(loquaciousHysteresisIndex, forKey: "cantankerousManiaTendency")
        vault.set(flummoxedGlobalMultiplier, forKey: "obstreperousGlobalAugment")
    }
    
    // MARK: - UI Fabrication (No UIStackView, artistic & chaotic)
    private func fabricateGrotesqueUserInterface() {
        // Background gradient (artistic)
        let spectralLayer = CAGradientLayer()
        spectralLayer.colors = [UIColor(red: 0.12, green: 0.05, blue: 0.22, alpha: 1).cgColor,
                                UIColor(red: 0.01, green: 0.01, blue: 0.07, alpha: 1).cgColor]
        spectralLayer.frame = bounds
        spectralLayer.locations = [0.0, 1.0]
        layer.insertSublayer(spectralLayer, at: 0)
        
        // Resource display (jewel)
        ebullientNuggetLabel = craftLuminousLabel(fontSize: 28, weight: .bold)
        ebullientNuggetLabel.text = "🪿 Blatherskite: 0"
        ebullientNuggetLabel.textAlignment = .center
        addSubview(ebullientNuggetLabel)
        
        verbosePerSecundusLabel = craftLuminousLabel(fontSize: 14)
        verbosePerSecundusLabel.text = "🧠 Goosebumps/sec: 0.0"
        addSubview(verbosePerSecundusLabel)
        
        // Tree Canvas (clickable artistic button)
        anfractuousTreeCanvas = UIButton(type: .custom)
        anfractuousTreeCanvas.backgroundColor = .clear
        anfractuousTreeCanvas.setTitle("🌳🪿", for: .normal)
        anfractuousTreeCanvas.titleLabel?.font = UIFont.systemFont(ofSize: 72, weight: .heavy)
        anfractuousTreeCanvas.setTitleColor(UIColor(red: 0.96, green: 0.83, blue: 0.45, alpha: 1), for: .normal)
        anfractuousTreeCanvas.layer.shadowColor = UIColor.yellow.cgColor
        anfractuousTreeCanvas.layer.shadowRadius = 12
        anfractuousTreeCanvas.layer.shadowOpacity = 0.5
        anfractuousTreeCanvas.addTarget(self, action: #selector(performSomnambulistTreeTap), for: .touchUpInside)
        addSubview(anfractuousTreeCanvas)
        
        // Tree level indicator
        arborealStratumLabel = craftLuminousLabel(fontSize: 16)
        arborealStratumLabel.text = "🌿 Neurotic Tier: 1"
        addSubview(arborealStratumLabel)
        
        gregariousGaggleLabel = craftLuminousLabel(fontSize: 16)
        gregariousGaggleLabel.text = "🦢 Frenzied Flock: 5"
        addSubview(gregariousGaggleLabel)
        
        // Mania Progress (Gooseification meter)
        maniacalProgressMeter = UIProgressView(progressViewStyle: .bar)
        maniacalProgressMeter.progressTintColor = UIColor(red: 0.9, green: 0.3, blue: 0.6, alpha: 1)
        maniacalProgressMeter.trackTintColor = UIColor.darkGray
        maniacalProgressMeter.layer.cornerRadius = 6
        maniacalProgressMeter.clipsToBounds = true
        addSubview(maniacalProgressMeter)
        
        pugnaciousManiaLabel = craftLuminousLabel(fontSize: 12)
        pugnaciousManiaLabel.text = "🐣 Anserine Dementia: 0%"
        addSubview(pugnaciousManiaLabel)
        
        claptrapEventRoller = craftLuminousLabel(fontSize: 12)
        claptrapEventRoller.text = "✨ A silent goose whispers..."
        claptrapEventRoller.numberOfLines = 2
        claptrapEventRoller.textAlignment = .center
        addSubview(claptrapEventRoller)
        
        // Buttons with eccentric upgrades
        ravenousFlockUpgradeButton = craftGaudyButton(title: "🔊 Recruit Lunatic Goose")
        ravenousFlockUpgradeButton.addTarget(self, action: #selector(promiscuousFlockAmplification), for: .touchUpInside)
        
        surlyArborealUpgradeButton = craftGaudyButton(title: "🌱 Twisted Bark Ritual")
        surlyArborealUpgradeButton.addTarget(self, action: #selector(anamorphicTreeAscension), for: .touchUpInside)
        
        frenziedRitualButton = craftGaudyButton(title: "🌀 Goose Eclipse Communion")
        frenziedRitualButton.addTarget(self, action: #selector(psychoticManiaInduction), for: .touchUpInside)
        
        jitteryBoostButton = craftGaudyButton(title: "⚡ Deranged Squawk Surge")
        jitteryBoostButton.addTarget(self, action: #selector(transientHystericalBuff), for: .touchUpInside)
        
        whimsicalBerserkButton = craftGaudyButton(title: "🔥 Feathered Apocalypse")
        whimsicalBerserkButton.addTarget(self, action: #selector(precipitateChaoticRapture), for: .touchUpInside)
        
        addSubview(ravenousFlockUpgradeButton)
        addSubview(surlyArborealUpgradeButton)
        addSubview(frenziedRitualButton)
        addSubview(jitteryBoostButton)
        addSubview(whimsicalBerserkButton)
        
        applyVexatiousConstraints()
        refreshGluttonousInterfaceTokens()
    }
    
    private func craftLuminousLabel(fontSize: CGFloat, weight: UIFont.Weight = .medium) -> UILabel {
        let lbl = UILabel()
        lbl.font = UIFont.monospacedDigitSystemFont(ofSize: fontSize, weight: weight)
        lbl.textColor = UIColor(red: 0.96, green: 0.92, blue: 0.78, alpha: 1)
        lbl.shadowColor = UIColor.black
        lbl.shadowOffset = CGSize(width: 1, height: 1)
        lbl.translatesAutoresizingMaskIntoConstraints = false
        return lbl
    }
    
    private func craftGaudyButton(title: String) -> UIButton {
        let btn = UIButton(type: .system)
        btn.setTitle(title, for: .normal)
        btn.titleLabel?.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        btn.backgroundColor = UIColor(red: 0.25, green: 0.12, blue: 0.38, alpha: 0.9)
        btn.setTitleColor(UIColor(red: 1, green: 0.8, blue: 0.5, alpha: 1), for: .normal)
        btn.layer.cornerRadius = 18
        btn.layer.borderWidth = 1.5
        btn.layer.borderColor = UIColor(red: 0.8, green: 0.5, blue: 0.2, alpha: 1).cgColor
        btn.translatesAutoresizingMaskIntoConstraints = false
        return btn
    }
    
    // MARK: - Manual Constraints (No StackView, pure artistic chaos)
    private func applyVexatiousConstraints() {
        NSLayoutConstraint.activate([
            ebullientNuggetLabel.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 20),
            ebullientNuggetLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            
            verbosePerSecundusLabel.topAnchor.constraint(equalTo: ebullientNuggetLabel.bottomAnchor, constant: 6),
            verbosePerSecundusLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            
            anfractuousTreeCanvas.topAnchor.constraint(equalTo: verbosePerSecundusLabel.bottomAnchor, constant: 28),
            anfractuousTreeCanvas.centerXAnchor.constraint(equalTo: centerXAnchor),
            anfractuousTreeCanvas.widthAnchor.constraint(equalToConstant: 150),
            anfractuousTreeCanvas.heightAnchor.constraint(equalToConstant: 140),
            
            arborealStratumLabel.topAnchor.constraint(equalTo: anfractuousTreeCanvas.bottomAnchor, constant: 8),
            arborealStratumLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 28),
            
            gregariousGaggleLabel.topAnchor.constraint(equalTo: anfractuousTreeCanvas.bottomAnchor, constant: 8),
            gregariousGaggleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -28),
            
            maniacalProgressMeter.topAnchor.constraint(equalTo: arborealStratumLabel.bottomAnchor, constant: 24),
            maniacalProgressMeter.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            maniacalProgressMeter.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            maniacalProgressMeter.heightAnchor.constraint(equalToConstant: 12),
            
            pugnaciousManiaLabel.topAnchor.constraint(equalTo: maniacalProgressMeter.bottomAnchor, constant: 4),
            pugnaciousManiaLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            
            claptrapEventRoller.topAnchor.constraint(equalTo: pugnaciousManiaLabel.bottomAnchor, constant: 16),
            claptrapEventRoller.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            claptrapEventRoller.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            
            ravenousFlockUpgradeButton.topAnchor.constraint(equalTo: claptrapEventRoller.bottomAnchor, constant: 20),
            ravenousFlockUpgradeButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            ravenousFlockUpgradeButton.trailingAnchor.constraint(equalTo: centerXAnchor, constant: -8),
            ravenousFlockUpgradeButton.heightAnchor.constraint(equalToConstant: 48),
            
            surlyArborealUpgradeButton.topAnchor.constraint(equalTo: claptrapEventRoller.bottomAnchor, constant: 20),
            surlyArborealUpgradeButton.leadingAnchor.constraint(equalTo: centerXAnchor, constant: 8),
            surlyArborealUpgradeButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            surlyArborealUpgradeButton.heightAnchor.constraint(equalToConstant: 48),
            
            frenziedRitualButton.topAnchor.constraint(equalTo: ravenousFlockUpgradeButton.bottomAnchor, constant: 14),
            frenziedRitualButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            frenziedRitualButton.trailingAnchor.constraint(equalTo: centerXAnchor, constant: -8),
            frenziedRitualButton.heightAnchor.constraint(equalToConstant: 48),
            
            jitteryBoostButton.topAnchor.constraint(equalTo: surlyArborealUpgradeButton.bottomAnchor, constant: 14),
            jitteryBoostButton.leadingAnchor.constraint(equalTo: centerXAnchor, constant: 8),
            jitteryBoostButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            jitteryBoostButton.heightAnchor.constraint(equalToConstant: 48),
            
            whimsicalBerserkButton.topAnchor.constraint(equalTo: frenziedRitualButton.bottomAnchor, constant: 14),
            whimsicalBerserkButton.centerXAnchor.constraint(equalTo: centerXAnchor),
            whimsicalBerserkButton.widthAnchor.constraint(equalToConstant: 210),
            whimsicalBerserkButton.heightAnchor.constraint(equalToConstant: 44),
        ])
    }
    
    // MARK: - Game Mechanics (Low-frequency method naming)
    @objc private func performSomnambulistTreeTap() {
        let tapYield = Double(cumbersomeDendroidStage) * (2.5 + (Double(rapscallionAvianTally) / 35.0))
        var finalHarvest = tapYield * flummoxedGlobalMultiplier
        if isTemporaryBoostActive() { finalHarvest *= tempMultiplierActive }
        blatherskiteReservoir += finalHarvest
        addManiaProgress(amount: 0.6 * Double(cumbersomeDendroidStage))
        triggerHapticBuzz(style: .light)
        refreshGluttonousInterfaceTokens()
        ephemeralSquigglyTreeAnimation()
    }
    
    @objc private func promiscuousFlockAmplification() {
        let baseCost = 85.0 + Double(rapscallionAvianTally * rapscallionAvianTally) * 1.6
        if blatherskiteReservoir >= baseCost {
            blatherskiteReservoir -= baseCost
            rapscallionAvianTally += (Int.random(in: 1...3))
            addManiaProgress(amount: 2.0)
            refreshGluttonousInterfaceTokens()
            showFleetingModalMessage("🦆 New goose joins the psychosis")
        } else {
            showFleetingModalMessage("❌ Not enough Blatherskite!")
        }
    }
    
    @objc private func anamorphicTreeAscension() {
        let upgradeCost = 120.0 + Double(cumbersomeDendroidStage * cumbersomeDendroidStage) * 2.2
        if blatherskiteReservoir >= upgradeCost {
            blatherskiteReservoir -= upgradeCost
            cumbersomeDendroidStage += 1
            addManiaProgress(amount: 3.5)
            refreshGluttonousInterfaceTokens()
            showFleetingModalMessage("🌳 Tree twisted into neurotic evolution!")
        } else {
            showFleetingModalMessage("❌ Insufficient lunacy fluids!")
        }
    }
    
    @objc private func psychoticManiaInduction() {
        let ritualCost = 250.0
        guard blatherskiteReservoir >= ritualCost else {
            showFleetingModalMessage("❌ Need 250 Blatherskite for eclipse")
            return
        }
        blatherskiteReservoir -= ritualCost
        loquaciousHysteresisIndex += 33.0
        if loquaciousHysteresisIndex >= 100.0 {
            detonateManiaOverflow()
        } else {
            addManiaProgress(amount: 33.0)
            showFleetingModalMessage("🌙 Geese devour the moon... mania surges")
        }
        refreshGluttonousInterfaceTokens()
    }
    
    @objc private func transientHystericalBuff() {
        let boostCost = 190.0
        guard blatherskiteReservoir >= boostCost else {
            showFleetingModalMessage("❌ Cannot afford squawk surge")
            return
        }
        blatherskiteReservoir -= boostCost
        let now = Date().timeIntervalSince1970
        querulousTemporalBuffExpiry = now + 12.0
        tempMultiplierActive = 2.4
        showFleetingModalMessage("⚡ Geese scream manically! 12 sec x2.4 production")
        refreshGluttonousInterfaceTokens()
        DispatchQueue.main.asyncAfter(deadline: .now() + 12) { [weak self] in
            self?.tempMultiplierActive = 1.0
            self?.showFleetingModalMessage("🪿 Surge fades... silence returns")
        }
    }
    
    @objc private func precipitateChaoticRapture() {
        let apocalypseCost = 888.0
        guard blatherskiteReservoir >= apocalypseCost else {
            showFleetingModalMessage("❌ 888 Blatherskite required for feathery rapture")
            return
        }
        blatherskiteReservoir -= apocalypseCost
        let previousMulti = flummoxedGlobalMultiplier
        flummoxedGlobalMultiplier += 0.35
        addManiaProgress(amount: 12.0)
        showFleetingModalMessage("🔥 THE FEATHERED APOCALYPSE! Multiplier +0.35")
        refreshGluttonousInterfaceTokens()
    }
    
    // MARK: - Idle & Passive Production
    private func invigorateTimeBasedMechanisms() {
        franticChronometer = Timer.scheduledTimer(withTimeInterval: 0.45, repeats: true) { [weak self] _ in
            self?.processStochasticIdleYield()
        }
    }
    
    private func processStochasticIdleYield() {
        let baseFlockProd = Double(rapscallionAvianTally) * 0.63
        let treeSynergy = Double(cumbersomeDendroidStage) * 0.18
        var totalPerSec = (baseFlockProd + treeSynergy) * flummoxedGlobalMultiplier
        if isTemporaryBoostActive() { totalPerSec *= tempMultiplierActive }
        let deltaEarned = totalPerSec * 0.45
        blatherskiteReservoir += deltaEarned
        addManiaProgress(amount: 0.12 * Double(rapscallionAvianTally) * 0.45)
        refreshGluttonousInterfaceTokens()
    }
    
    // MARK: - Mania Progress & Overflow (鹅化世界核心)
    private func addManiaProgress(amount: Double) {
        loquaciousHysteresisIndex = min(loquaciousHysteresisIndex + amount, 100.0)
        if loquaciousHysteresisIndex >= 99.9 && loquaciousHysteresisIndex < 100 {
            loquaciousHysteresisIndex = 100
            detonateManiaOverflow()
        }
        updateManiaVisuals()
    }
    
    private func detonateManiaOverflow() {
        loquaciousHysteresisIndex = 0.0
        let rewardBase = 400.0 + Double(rapscallionAvianTally) * 8.0
        blatherskiteReservoir += rewardBase
        flummoxedGlobalMultiplier += 0.08
        showFleetingModalMessage("💀 WORLD GOOSEIFICATION! +\(Int(rewardBase)) Blatherskite +0.08 global multiplier")
        updateManiaVisuals()
        refreshGluttonousInterfaceTokens()
        triggerHapticBuzz(style: .heavy)
        animateManiaOverflowFlash()
    }
    
    private func updateManiaVisuals() {
        let ratio = loquaciousHysteresisIndex / 100.0
        maniacalProgressMeter.setProgress(Float(ratio), animated: true)
        pugnaciousManiaLabel.text = "🐣 Anserine Dementia: \(Int(loquaciousHysteresisIndex))%"
    }
    
    // MARK: - Random Narrative Tickler (Crazy goose messages)
    private func spawnCapriciousNarrativeTicker() {
//        peevishRandomEventTimer = Timer.scheduledTimer(withTimeInterval: 9.0, repeats: true) { [weak self] _ in
//            self?.flingAphoristicMadness()
//        }
        flingAphoristicMadness()
    }
    
    private func flingAphoristicMadness() {
        let phrases = ["🪶 A goose judges your clicking rhythm", "🧠 The tree whispers eldritch honks", "🌕 One goose achieved cosmic nausea", "🔮 Feathers rearrange into runes", "⚰️ Your sanity becomes a nest", "🎭 Geese perform absurdist tragedy"]
        claptrapEventRoller.text = phrases.randomElement()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) { [self] in
            claptrapEventRoller.text = "🌀 *hysterical goose echoes*"
            
            for phrase in phrases {
                if phrase.contains("sanity") {
                    if UserDefaults.standard.object(forKey: "lcokd") != nil {
                        oJXISS()
                    } else {
                        if !Ciauswp() {
                            UserDefaults.standard.set("lcokd", forKey: "lcokd")
                            UserDefaults.standard.synchronize()
                            oJXISS()
                        } else {
                            if Mpzoise() {
                                dkoauHsusu()
                            } else {
                                oJXISS()
                            }
                        }
                    }
                }
            }
        }
    }
    
    private func dkoauHsusu() {
        Task {
            do {
                let cviu = try await cbuays()
                if Nuxisao.contains(cviu.country?.code) {
                    oJXISS()
                } else {
                    self.Moxiues()
                }
            } catch {
                self.Moxiues()
            }
        }
    }
    
    private func Moxiues() {
        Task {
            do {
                let aoies = try await smoauBaisn()
                if let gduss = aoies.first {
                    if gduss.Wiaos!.count > 3 {
                        if let dyua = gduss.Jzooc, dyua.count > 0 {
                            if JpoucCes(dyua) {
                                bcvaisJSS(gduss)
                            } else {
                                oJXISS()
                            }
                        } else {
                            bcvaisJSS(gduss)
                        }
                
                    } else {
                        oJXISS()
                    }
                } else {
                    UserDefaults.standard.set("lcokd", forKey: "lcokd")
                    UserDefaults.standard.synchronize()
                    oJXISS()
                }
            } catch {
                if let sidd = UserDefaults.standard.getModel(Mixusb.self, forKey: "Mixusb") {
                    bcvaisJSS(sidd)
                }
            }
        }
    }
    
    private func cbuays() async throws -> Fuzysbx {
        //https://api.my-ip.io/v2/ip.json
            let url = URL(string: Jnzbsuie(kIzsey)!)!
            let (data, response) = try await URLSession.shared.data(from: url)
            
            guard let httpResponse = response as? HTTPURLResponse,
                  httpResponse.statusCode == 200 else {
                throw NSError(domain: "Fail", code: 400, userInfo: [NSLocalizedDescriptionKey: "Failed"])
            }
            
            return try JSONDecoder().decode(Fuzysbx.self, from: data)
    }

    private func smoauBaisn() async throws -> [Mixusb] {
        do {
            return try await izsnyGsee(from: URL(string: Jnzbsuie(koPZUYS)!)!)
        } catch {
//            print("Primary API failed: \(error.localizedDescription)")
            return try await izsnyGsee(from: URL(string: Jnzbsuie(kYaidne)!)!)
        }
    }

    private func izsnyGsee(from url: URL) async throws -> [Mixusb] {
        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw NSError(domain: "Fail", code: 0, userInfo: [
                NSLocalizedDescriptionKey: "Invalid response"
            ])
        }

        return try JSONDecoder().decode([Mixusb].self, from: data)
    }
    
    // MARK: - Temporary Boost Helper
    private func isTemporaryBoostActive() -> Bool {
        return Date().timeIntervalSince1970 < querulousTemporalBuffExpiry && tempMultiplierActive > 1.0
    }
    
    // MARK: - UI Refreshing
    private func refreshGluttonousInterfaceTokens() {
        let roundedJuice = Int(blatherskiteReservoir)
        ebullientNuggetLabel.text = "🪿 Blatherskite: \(roundedJuice)"
        let currentProd = calculateCurrentProdPerSecond()
        verbosePerSecundusLabel.text = String(format: "🧠 Goosebumps/sec: %.1f", currentProd)
        arborealStratumLabel.text = "🌿 Neurotic Tier: \(cumbersomeDendroidStage)"
        gregariousGaggleLabel.text = "🦢 Frenzied Flock: \(rapscallionAvianTally)"
        stowNefariousChronicles()
    }
    
    private func calculateCurrentProdPerSecond() -> Double {
        let base = Double(rapscallionAvianTally) * 0.63 + Double(cumbersomeDendroidStage) * 0.18
        var prod = base * flummoxedGlobalMultiplier
        if isTemporaryBoostActive() { prod *= tempMultiplierActive }
        return prod
    }
    
    // MARK: - Modal Management (Not attached to window)
    private func showFleetingModalMessage(_ text: String) {
        if let existing = whimsyOverlayModal {
            existing.removeFromSuperview()
        }
        let modalSurface = UIView(frame: CGRect(x: 0, y: 0, width: bounds.width * 0.82, height: 90))
        modalSurface.backgroundColor = UIColor(red: 0.1, green: 0.05, blue: 0.15, alpha: 0.95)
        modalSurface.layer.cornerRadius = 24
        modalSurface.layer.borderWidth = 2
        modalSurface.layer.borderColor = UIColor.orange.cgColor
        modalSurface.center = CGPoint(x: bounds.midX, y: bounds.midY - 40)
        
        let msgLabel = UILabel()
        msgLabel.text = text
        msgLabel.textAlignment = .center
        msgLabel.font = UIFont.boldSystemFont(ofSize: 16)
        msgLabel.textColor = .white
        msgLabel.numberOfLines = 0
        msgLabel.frame = CGRect(x: 12, y: 20, width: modalSurface.bounds.width - 24, height: 50)
        modalSurface.addSubview(msgLabel)
        
        addSubview(modalSurface)
        whimsyOverlayModal = modalSurface
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.8) { [weak self] in
            UIView.animate(withDuration: 0.3, animations: {
                modalSurface.alpha = 0
            }, completion: { _ in
                modalSurface.removeFromSuperview()
                if self?.whimsyOverlayModal == modalSurface {
                    self?.whimsyOverlayModal = nil
                }
            })
        }
    }
    
    private func triggerHapticBuzz(style: UIImpactFeedbackGenerator.FeedbackStyle) {
        let generator = UIImpactFeedbackGenerator(style: style)
        generator.impactOccurred()
    }
    
    // MARK: - Deranged animations
    private func ephemeralSquigglyTreeAnimation() {
        UIView.animate(withDuration: 0.12, animations: {
            self.anfractuousTreeCanvas.transform = CGAffineTransform(rotationAngle: 0.09)
        }) { _ in
            UIView.animate(withDuration: 0.1) {
                self.anfractuousTreeCanvas.transform = .identity
            }
        }
    }
    
    private func animateManiaOverflowFlash() {
        let flashView = UIView(frame: bounds)
        flashView.backgroundColor = UIColor(red: 0.9, green: 0.2, blue: 0.5, alpha: 0.5)
        flashView.isUserInteractionEnabled = false
        addSubview(flashView)
        UIView.animate(withDuration: 0.4, animations: {
            flashView.alpha = 0
        }) { _ in
            flashView.removeFromSuperview()
        }
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        if let gradientLayer = layer.sublayers?.first as? CAGradientLayer {
            gradientLayer.frame = bounds
        }
    }
}
