import Foundation
import SwiftData

/// Przykładowe słówka: do podglądów (#Preview) i do przycisku
/// „Dodaj przykładowe słówka”, gdy lista jest pusta.
enum PrzykladoweDane {
    static let pary: [(przod: String, tyl: String)] = [
        ("pies", "dog"),
        ("kot", "cat"),
        ("dom", "house"),
        ("jabłko", "apple"),
        ("książka", "book"),
    ]

    /// Wstawia przykładowe słówka do bazy.
    static func wstaw(do kontekst: ModelContext) {
        for (indeks, para) in pary.enumerated() {
            // Każde słówko dostaje trochę inną datę, żeby kolejność na liście była stała.
            let data = Date.now.addingTimeInterval(Double(indeks))
            kontekst.insert(Slowko(przod: para.przod, tyl: para.tyl, dataDodania: data))
        }
    }

    /// Baza tylko w pamięci (nic nie zapisuje na dysku) – na potrzeby podglądów.
    static let kontenerPodgladu: ModelContainer = {
        let konfiguracja = ModelConfiguration(isStoredInMemoryOnly: true)
        // try! – jeśli to się nie uda, podgląd i tak nie ma sensu, więc niech się wysypie.
        let kontener = try! ModelContainer(for: Slowko.self, configurations: konfiguracja)
        wstaw(do: kontener.mainContext)
        return kontener
    }()
}
