import Foundation
import SwiftUI
import SwiftData

/// Formularz wysuwany od dołu: dwa pola tekstowe i przycisk „Zapisz”.
struct DodajSlowkoView: View {
    @Environment(\.modelContext) private var modelContext
    /// Pozwala zamknąć ten ekran (schować arkusz).
    @Environment(\.dismiss) private var dismiss

    // @State – dane, które „żyją” w tym widoku. Zmiana odświeża widok.
    @State private var przod = ""
    @State private var tyl = ""

    /// Które pole ma kursor (klawiaturę).
    @FocusState private var aktywnePole: Pole?
    private enum Pole: Hashable { case przod, tyl }

    private var przodBezSpacji: String { przod.trimmingCharacters(in: .whitespacesAndNewlines) }
    private var tylBezSpacji: String { tyl.trimmingCharacters(in: .whitespacesAndNewlines) }
    private var moznaZapisac: Bool { !przodBezSpacji.isEmpty && !tylBezSpacji.isEmpty }

    var body: some View {
        NavigationStack {
            Form {
                Section("Słówko") {
                    TextField("np. pies", text: $przod)
                        .focused($aktywnePole, equals: .przod)
                        .submitLabel(.next)
                        .onSubmit { aktywnePole = .tyl }
                }
                Section("Tłumaczenie") {
                    TextField("np. dog", text: $tyl)
                        .focused($aktywnePole, equals: .tyl)
                        .submitLabel(.done)
                        .onSubmit { zapisz() }
                }
            }
            .textInputAutocapitalization(.never)
            .navigationTitle("Nowe słówko")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Anuluj") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Zapisz") { zapisz() }
                        .disabled(!moznaZapisac)
                }
            }
            // Po otwarciu od razu ustaw kursor w pierwszym polu.
            .onAppear { aktywnePole = .przod }
        }
    }

    private func zapisz() {
        guard moznaZapisac else { return }
        modelContext.insert(Slowko(przod: przodBezSpacji, tyl: tylBezSpacji))
        dismiss()
    }
}

#Preview {
    DodajSlowkoView()
        .modelContainer(for: Slowko.self, inMemory: true)
}
