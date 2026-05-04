import UIKit

final class NacreBadge: UIView {
    private let header = UILabel()
    private let value = UILabel()
    private let stack = UIStackView()

    init(caption: String) {
        super.init(frame: .zero)
        layer.cornerRadius = 16
        layer.cornerCurve = .continuous
        backgroundColor = UIColor.white.withAlphaComponent(0.12)
        layer.borderWidth = 1
        layer.borderColor = UIColor.white.withAlphaComponent(0.14).cgColor

        header.font = UIFont.systemFont(ofSize: 9, weight: .semibold)
        header.textColor = UIColor.white.withAlphaComponent(0.72)
        header.text = caption.uppercased()
        header.adjustsFontSizeToFitWidth = true
        header.minimumScaleFactor = 0.65
        header.textAlignment = .center

        value.font = UIFont.systemFont(ofSize: 22, weight: .black)
        value.textColor = .white
        value.textAlignment = .center
        value.adjustsFontSizeToFitWidth = true
        value.minimumScaleFactor = 0.7

        value.setContentCompressionResistancePriority(.required, for: .horizontal)

        stack.axis = .vertical
        stack.alignment = .fill
        stack.spacing = 1
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.addArrangedSubview(header)
        stack.addArrangedSubview(value)
        addSubview(stack)

        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 10),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -10),
            stack.topAnchor.constraint(equalTo: topAnchor, constant: 6),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -6)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func inscribe(_ text: String) {
        value.text = text
    }

    func applyCompactMetrics(_ compact: Bool) {
        header.font = UIFont.systemFont(ofSize: compact ? 8 : 9, weight: .semibold)
        value.font = UIFont.systemFont(ofSize: compact ? 18 : 22, weight: .black)
        stack.spacing = compact ? 0 : 1
    }
}
