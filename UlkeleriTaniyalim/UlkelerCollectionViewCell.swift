import UIKit

class UlkelerCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var imageViewUlke: UIImageView!
    @IBOutlet weak var textViewUlke: UILabel!

    func setCountry(_ country: Country) {
        imageViewUlke.image = UIImage(named: country.image)
        textViewUlke.text = country.name
        isAccessibilityElement = true
        accessibilityLabel = country.name
        accessibilityTraits = .button
    }
}
