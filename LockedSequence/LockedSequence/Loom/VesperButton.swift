import UIKit

final class VesperButton: UIButton {
    init(title: String, tint: UIColor) {
        super.init(frame: .zero)
        setTitle(title, for: .normal)
        setTitleColor(.white, for: .normal)
        titleLabel?.font = UIFont.systemFont(ofSize: 15, weight: .bold)
        titleLabel?.adjustsFontSizeToFitWidth = true
        titleLabel?.minimumScaleFactor = 0.72
        titleLabel?.lineBreakMode = .byTruncatingTail
        contentEdgeInsets = UIEdgeInsets(top: 8, left: 14, bottom: 8, right: 14)
        layer.cornerRadius = 18
        layer.cornerCurve = .continuous
        backgroundColor = tint.withAlphaComponent(0.22)
        layer.borderWidth = 1
        layer.borderColor = tint.withAlphaComponent(0.5).cgColor
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override var isHighlighted: Bool {
        didSet {
            transform = isHighlighted ? CGAffineTransform(scaleX: 0.97, y: 0.97) : .identity
            alpha = isHighlighted ? 0.88 : 1
        }
    }

    func applyCompactMetrics(_ compact: Bool) {
        titleLabel?.font = UIFont.systemFont(ofSize: compact ? 13 : 15, weight: .bold)
        contentEdgeInsets = UIEdgeInsets(top: compact ? 6 : 8, left: compact ? 10 : 14, bottom: compact ? 6 : 8, right: compact ? 10 : 14)
        layer.cornerRadius = compact ? 16 : 18
    }
}
