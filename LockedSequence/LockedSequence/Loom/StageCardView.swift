import UIKit

final class StageCardView: UIControl {
    private let ordinalLabel = UILabel()
    private let titleLabel = UILabel()
    private let captionLabel = UILabel()
    private let footnoteLabel = UILabel()

    init(ordinal: String, title: String, caption: String, footnote: String, tint: UIColor) {
        super.init(frame: .zero)
        layer.cornerRadius = 26
        layer.cornerCurve = .continuous
        backgroundColor = tint.withAlphaComponent(0.16)
        layer.borderWidth = 1
        layer.borderColor = tint.withAlphaComponent(0.48).cgColor

        ordinalLabel.text = ordinal
        ordinalLabel.font = UIFont.monospacedDigitSystemFont(ofSize: 28, weight: .black)
        ordinalLabel.textColor = .white

        titleLabel.text = title
        titleLabel.font = UIFont.systemFont(ofSize: 20, weight: .black)
        titleLabel.textColor = .white
        titleLabel.numberOfLines = 1

        captionLabel.text = caption
        captionLabel.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        captionLabel.textColor = UIColor.white.withAlphaComponent(0.76)
        captionLabel.numberOfLines = 3

        footnoteLabel.text = footnote.uppercased()
        footnoteLabel.font = UIFont.systemFont(ofSize: 11, weight: .heavy)
        footnoteLabel.textColor = tint == UIColor.white.withAlphaComponent(0.18) ? UIColor.white.withAlphaComponent(0.48) : AegisCodex.goldHaze
        footnoteLabel.numberOfLines = 1

        let textColumn = UIStackView(arrangedSubviews: [titleLabel, captionLabel, footnoteLabel])
        textColumn.axis = .vertical
        textColumn.spacing = 8
        textColumn.translatesAutoresizingMaskIntoConstraints = false

        ordinalLabel.translatesAutoresizingMaskIntoConstraints = false
        addSubview(ordinalLabel)
        addSubview(textColumn)

        NSLayoutConstraint.activate([
            ordinalLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 18),
            ordinalLabel.topAnchor.constraint(equalTo: topAnchor, constant: 18),
            ordinalLabel.widthAnchor.constraint(equalToConstant: 52),

            textColumn.leadingAnchor.constraint(equalTo: ordinalLabel.trailingAnchor, constant: 14),
            textColumn.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -18),
            textColumn.topAnchor.constraint(equalTo: topAnchor, constant: 18),
            textColumn.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -18)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override var isHighlighted: Bool {
        didSet {
            transform = isHighlighted ? CGAffineTransform(scaleX: 0.986, y: 0.986) : .identity
            alpha = isHighlighted ? 0.9 : 1
        }
    }
}
