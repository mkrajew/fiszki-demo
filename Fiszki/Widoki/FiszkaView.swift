import SwiftUI

/// Karta, która po dotknięciu obraca się w 3D i pokazuje drugą stronę.
///
/// Jak działa obrót: karta ma dwie strony ułożone jedna na drugiej.
/// 1. Przód obraca się z 0° do 90° – staje bokiem, więc znika.
/// 2. Zaraz potem tył obraca się z -90° (bokiem, niewidoczny) do 0°.
/// Razem wygląda to jak jedna karta odwracana na drugą stronę.
struct FiszkaView: View {
    let przod: String
    let tyl: String

    @State private var pokazujeTyl = false
    @State private var katPrzodu = 0.0
    @State private var katTylu = -90.0

    /// Czas jednej połowy obrotu (w sekundach).
    private let polowaObrotu = 0.2

    var body: some View {
        ZStack {
            StronaKarty(podpis: "Tłumaczenie", tekst: tyl, kolor: .green)
                .rotation3DEffect(.degrees(katTylu), axis: (x: 0, y: 1, z: 0), perspective: 0.5)
            StronaKarty(podpis: "Słówko", tekst: przod, kolor: .blue)
                .rotation3DEffect(.degrees(katPrzodu), axis: (x: 0, y: 1, z: 0), perspective: 0.5)
        }
        .aspectRatio(3 / 4, contentMode: .fit)
        // Cała karta reaguje na dotknięcie, także puste miejsca.
        .contentShape(.rect)
        .onTapGesture { obroc() }
    }

    private func obroc() {
        if pokazujeTyl {
            // Tył chowa się, potem wraca przód.
            withAnimation(.easeIn(duration: polowaObrotu)) { katTylu = -90 }
            withAnimation(.easeOut(duration: polowaObrotu).delay(polowaObrotu)) { katPrzodu = 0 }
        } else {
            // Przód chowa się, potem pokazuje się tył.
            withAnimation(.easeIn(duration: polowaObrotu)) { katPrzodu = 90 }
            withAnimation(.easeOut(duration: polowaObrotu).delay(polowaObrotu)) { katTylu = 0 }
        }
        pokazujeTyl.toggle()
    }
}

/// Wygląd jednej strony karty.
private struct StronaKarty: View {
    let podpis: String
    let tekst: String
    let kolor: Color

    var body: some View {
        VStack(spacing: 12) {
            Text(podpis.uppercased())
                .font(.caption)
                .bold()
                .foregroundStyle(kolor)
            Text(tekst)
                .font(.system(size: 40, weight: .semibold))
                .multilineTextAlignment(.center)
                .minimumScaleFactor(0.5)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(kolor.opacity(0.12), in: .rect(cornerRadius: 24))
        .overlay {
            RoundedRectangle(cornerRadius: 24)
                .stroke(kolor.opacity(0.4), lineWidth: 2)
        }
    }
}

#Preview {
    FiszkaView(przod: "pies", tyl: "dog")
        .padding(32)
}
