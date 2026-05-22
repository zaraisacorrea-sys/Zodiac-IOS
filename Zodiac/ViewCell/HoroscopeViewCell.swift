import UIKit

class HoroscopeViewCell: UITableViewCell {

    @IBOutlet weak var horoscopeImageView: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var dateLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupGradientBorder()
    }

    private func setupGradientBorder() {

        horoscopeImageView.clipsToBounds = true
        horoscopeImageView.layer.cornerRadius =  horoscopeImageView.frame.width / 2
        horoscopeImageView.contentMode = .scaleAspectFit
        let padding: CGFloat = 4

        let borderFrame = horoscopeImageView.frame.insetBy(dx: -padding, dy: -padding)

        let borderView = UIView(frame: borderFrame)
        borderView.backgroundColor = .clear
        borderView.layer.cornerRadius = borderView.frame.width / 2
        borderView.clipsToBounds = false

        contentView.insertSubview(borderView, belowSubview: horoscopeImageView)

        let gradient = CAGradientLayer()
        gradient.frame = borderView.bounds

        gradient.colors = [
            UIColor(hue: 0.92, saturation: 1.0, brightness: 1.0, alpha: 1).cgColor,
            UIColor(hue: 0.75, saturation: 1.0, brightness: 1.0, alpha: 1).cgColor,
            UIColor(hue: 0.58, saturation: 1.0, brightness: 1.0, alpha: 1).cgColor
        ]

        gradient.locations = [0.0, 0.5, 1.0]
        gradient.startPoint = CGPoint(x: 0, y: 0)
        gradient.endPoint = CGPoint(x: 1, y: 1)

        let shape = CAShapeLayer()
        shape.lineWidth = 6

        shape.path = UIBezierPath(
            ovalIn: borderView.bounds.insetBy(dx: 3, dy: 3)
        ).cgPath

        shape.fillColor = UIColor.clear.cgColor
        shape.strokeColor = UIColor.black.cgColor
        gradient.mask = shape

        borderView.layer.addSublayer(gradient)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

    }
    
 func render(horoscope: Horoscope) {
    nameLabel.text = horoscope.name
    dateLabel.text = horoscope.date
     horoscopeImageView.image = horoscope.getImage()
     
    }
}
