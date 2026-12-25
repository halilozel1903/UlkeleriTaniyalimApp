import UIKit

class UlkeViewController: UIViewController {
    @IBOutlet weak var imageViewUlke: UIImageView!
    @IBOutlet weak var labelUlkeAdi: UILabel!
    @IBOutlet weak var textViewUlkeDetay: UITextView!

    var country: Country?

    override func viewDidLoad() {
        super.viewDidLoad()
        guard let country else { return }
        imageViewUlke.image = UIImage(named: country.image)
        labelUlkeAdi.text = country.name
        textViewUlkeDetay.font = .preferredFont(forTextStyle: .body)
        textViewUlkeDetay.adjustsFontForContentSizeCategory = true
        textViewUlkeDetay.text = """
        \(country.description)

        Capital: \(country.capital)
        Language: \(country.language)
        Currency: \(country.currency)
        Calling code: \(country.callingCode)
        """
    }

    @IBAction func buttonBack(_ sender: Any) {
        dismiss(animated: true)
    }
}
