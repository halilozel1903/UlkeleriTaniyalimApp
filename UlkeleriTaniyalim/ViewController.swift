import UIKit

class ViewController: UIViewController, UICollectionViewDataSource, UICollectionViewDelegate {
    @IBOutlet weak var collectionViewUlke: UICollectionView!

    private var countries: [Country] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        do {
            countries = try Country.loadAll()
        } catch {
            assertionFailure("Could not read the countries: \(error)")
        }
        collectionViewUlke.dataSource = self
        collectionViewUlke.delegate = self
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let destination = segue.destination as? UlkeViewController {
            destination.country = sender as? Country
        }
    }

    // MARK: - UICollectionViewDataSource

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        countries.count
    }

    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "UlkeCell", for: indexPath)
        (cell as? UlkelerCollectionViewCell)?.setCountry(countries[indexPath.item])
        return cell
    }

    // MARK: - UICollectionViewDelegate

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        performSegue(withIdentifier: "showDetail", sender: countries[indexPath.item])
    }
}
