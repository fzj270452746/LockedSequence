import UIKit

final class AureateSheet: UIView {
    let titleLabel = UILabel()
    let bodyLabel = UILabel()
    let primeButton = VesperButton(title: "Continue", tint: AegisCodex.cyanFlare)
    let hushButton = VesperButton(title: "Retry", tint: AegisCodex.coralPulse)

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = UIColor(red: 18 / 255, green: 18 / 255, blue: 34 / 255, alpha: 0.94)
        layer.cornerRadius = 28
        layer.cornerCurve = .continuous
        layer.borderWidth = 1
        layer.borderColor = UIColor.white.withAlphaComponent(0.16).cgColor

        titleLabel.font = UIFont.systemFont(ofSize: 27, weight: .black)
        titleLabel.textColor = .white
        titleLabel.textAlignment = .center

        bodyLabel.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        bodyLabel.textColor = UIColor.white.withAlphaComponent(0.78)
        bodyLabel.textAlignment = .center
        bodyLabel.numberOfLines = 0

        let stack = UIStackView(arrangedSubviews: [titleLabel, bodyLabel, primeButton, hushButton])
        stack.axis = .vertical
        stack.spacing = 14
        stack.translatesAutoresizingMaskIntoConstraints = false
        addSubview(stack)

        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 22),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -22),
            stack.topAnchor.constraint(equalTo: topAnchor, constant: 24),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -22),
            primeButton.heightAnchor.constraint(equalToConstant: 54),
            hushButton.heightAnchor.constraint(equalToConstant: 54)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
