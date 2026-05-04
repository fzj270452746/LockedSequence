import UIKit

final class UmberPulseView: UIView {
    override class var layerClass: AnyClass {
        CAGradientLayer.self
    }

    private var glaze: CAGradientLayer {
        layer as! CAGradientLayer
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        isUserInteractionEnabled = false
        glaze.colors = [
            AegisCodex.auroraInk.cgColor,
            UIColor(red: 53 / 255, green: 31 / 255, blue: 92 / 255, alpha: 1).cgColor,
            UIColor(red: 18 / 255, green: 42 / 255, blue: 84 / 255, alpha: 1).cgColor
        ]
        glaze.startPoint = CGPoint(x: 0, y: 0)
        glaze.endPoint = CGPoint(x: 1, y: 1)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
