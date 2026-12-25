import Foundation

struct Country: Decodable {
    let name: String
    /// The name of the flag in the asset catalog.
    let image: String
    let capital: String
    let currency: String
    let callingCode: String
    let language: String
    let description: String

    /// Reads the countries from UlkeList.plist, in alphabetical order.
    static func loadAll(from bundle: Bundle = .main) throws -> [Country] {
        guard let url = bundle.url(forResource: "UlkeList", withExtension: "plist") else {
            throw CocoaError(.fileNoSuchFile)
        }
        let countries = try PropertyListDecoder().decode([Country].self, from: Data(contentsOf: url))
        return countries.sorted { $0.name < $1.name }
    }
}
