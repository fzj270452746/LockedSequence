import UIKit

final class MarqueeCard: UIControl {
    private let overline = UILabel()
    private let titleLabel = UILabel()
    private let bodyLabel = UILabel()

    init(overlineText: String, title: String, body: String) {
        super.init(frame: .zero)
        layer.cornerRadius = 26
        layer.cornerCurve = .continuous
        backgroundColor = UIColor.white.withAlphaComponent(0.1)
        layer.borderWidth = 1
        layer.borderColor = UIColor.white.withAlphaComponent(0.15).cgColor

        overline.text = overlineText.uppercased()
        overline.font = UIFont.systemFont(ofSize: 11, weight: .heavy)
        overline.textColor = AegisCodex.goldHaze

        titleLabel.text = title
        titleLabel.font = UIFont.systemFont(ofSize: 24, weight: .black)
        titleLabel.textColor = .white
        titleLabel.numberOfLines = 0

        bodyLabel.text = body
        bodyLabel.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        bodyLabel.textColor = UIColor.white.withAlphaComponent(0.76)
        bodyLabel.numberOfLines = 0

        let stack = UIStackView(arrangedSubviews: [overline, titleLabel, bodyLabel])
        stack.axis = .vertical
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false
        addSubview(stack)

        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 18),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -18),
            stack.topAnchor.constraint(equalTo: topAnchor, constant: 18),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -18)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func retitle(_ text: String) {
        titleLabel.text = text
    }

    func rebody(_ text: String) {
        bodyLabel.text = text
    }

    override var isHighlighted: Bool {
        didSet {
            alpha = isHighlighted ? 0.86 : 1
            transform = isHighlighted ? CGAffineTransform(scaleX: 0.985, y: 0.985) : .identity
        }
    }
}
