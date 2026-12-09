import SwiftUI
import SwiftData

/// Ekran główny: lista słówek, przycisk „+” do dodawania i przycisk „Ucz się”.
struct ListaSlowekView: View {
    /// Dostęp do bazy danych – przez niego dodajemy i usuwamy słówka.
    @Environment(\.modelContext) private var modelContext

    /// @Query pobiera słówka z bazy i sam odświeża widok, gdy coś się zmieni.
    @Query(sort: \Slowko.dataDodania, order: .reverse) private var slowka: [Slowko]

    /// Czy formularz dodawania jest otwarty.
    @State private var pokazDodawanie = false

    var body: some View {
        NavigationStack {
            Group {
                if slowka.isEmpty {
                    pustaLista
                } else {
                    lista
                }
            }
            .navigationTitle("Moje fiszki")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Dodaj", systemImage: "plus") {
                        pokazDodawanie = true
                    }
                }
                ToolbarItem(placement: .bottomBar) {
                    NavigationLink {
                        NaukaView(slowka: slowka)
                    } label: {
                        Label("Ucz się", systemImage: "play.fill")
                    }
                    .disabled(slowka.isEmpty)
                }
            }
            .sheet(isPresented: $pokazDodawanie) {
                DodajSlowkoView()
            }
        }
    }

    private var lista: some View {
        List {
            ForEach(slowka) { slowko in
                HStack {
                    Text(slowko.przod)
                    Spacer()
                    Text(slowko.tyl)
                        .foregroundStyle(.secondary)
                }
            }
            // Przesunięcie wiersza w lewo pokazuje przycisk „Usuń”.
            .onDelete(perform: usun)
        }
    }

    private var pustaLista: some View {
        ContentUnavailableView {
            Label("Brak słówek", systemImage: "rectangle.stack")
        } description: {
            Text("Dodaj pierwsze słówko przyciskiem +.")
        } actions: {
            Button("Dodaj przykładowe słówka") {
                PrzykladoweDane.wstaw(do: modelContext)
            }
        }
    }

    private func usun(_ indeksy: IndexSet) {
        for indeks in indeksy {
            modelContext.delete(slowka[indeks])
        }
    }
}

#Preview("Ze słówkami") {
    ListaSlowekView()
        .modelContainer(PrzykladoweDane.kontenerPodgladu)
}

#Preview("Pusta lista") {
    ListaSlowekView()
        .modelContainer(for: Slowko.self, inMemory: true)
}
