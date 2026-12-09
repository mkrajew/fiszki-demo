import Foundation
import SwiftData

/// Jedna fiszka: słówko i jego tłumaczenie.
/// `@Model` sprawia, że SwiftData sam zapisuje obiekty tej klasy w pamięci telefonu.
@Model
final class Slowko {
    var przod: String
    var tyl: String
    var dataDodania: Date

    init(przod: String, tyl: String, dataDodania: Date = .now) {
        self.przod = przod
        self.tyl = tyl
        self.dataDodania = dataDodania
    }
}
