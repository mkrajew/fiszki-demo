import SwiftUI
import SwiftData

/// Tryb nauki: fiszki w losowej kolejności, przewijane palcem w bok.
struct NaukaView: View {
    /// Słówka potasowane raz, przy wejściu na ekran.
    @State private var kolejka: [Slowko]
    /// Numer fiszki, która jest teraz na ekranie.
    @State private var biezaca = 0

    init(slowka: [Slowko]) {
        // State(initialValue:) – wartość początkowa ustawiana tylko raz,
        // więc kolejność nie zmieni się w trakcie nauki.
        _kolejka = State(initialValue: slowka.shuffled())
    }

    var body: some View {
        VStack(spacing: 16) {
            Text("\(biezaca + 1) / \(kolejka.count)")
                .font(.headline)
                .foregroundStyle(.secondary)

            // TabView w stylu .page = strony przewijane palcem w lewo i w prawo.
            TabView(selection: $biezaca) {
                ForEach(Array(kolejka.enumerated()), id: \.element.id) { indeks, slowko in
                    FiszkaView(przod: slowko.przod, tyl: slowko.tyl)
                        .padding(.horizontal, 32)
                        .tag(indeks)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))

            Text("Dotknij, aby obrócić · przesuń, aby zmienić")
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .padding(.vertical)
        .navigationTitle("Nauka")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    let slowka = (try? PrzykladoweDane.kontenerPodgladu.mainContext.fetch(FetchDescriptor<Slowko>())) ?? []
    return NavigationStack {
        NaukaView(slowka: slowka)
    }
}
