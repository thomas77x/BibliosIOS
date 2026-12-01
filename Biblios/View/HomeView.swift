import SwiftUI

struct HomeView: View {
    var body: some View {
        TabView {
            LibrosView()
                .tabItem { Label("Libros", systemImage: "book") }
            PrestamosView()
                .tabItem { Label("Préstamos", systemImage: "arrow.left.arrow.right") }
            AlumnosView()
                .tabItem { Label("Alumnos", systemImage: "person") }
            CategoriasView()
                .tabItem { Label("Categorías", systemImage: "tag") }
            MasView()
                .tabItem { Label("Más", systemImage: "ellipsis") }
        }
    }
}

#Preview {
    HomeView()
        .environment(SesionViewModel())
}
