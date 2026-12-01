import SwiftUI

struct LibroDetalleView: View {
    var vm: LibrosViewModel
    var libro: Libro
    @Environment(\.dismiss) private var dismiss

    var actual: Libro { vm.libros.first { $0.idLibro == libro.idLibro } ?? libro }

    var body: some View {
        List {
            Section {
                Image(systemName: "book.closed")
                    .font(.system(size: 60))
                    .foregroundStyle(.tint)
                    .frame(maxWidth: .infinity, minHeight: 150)
            }
            Section {
                Text(actual.titulo).font(.title2).bold()
                Text(actual.autor).foregroundStyle(.secondary)
                LabeledContent("Categoría", value: vm.nombreCategoria(actual.idCategoria))
                LabeledContent("idLibro", value: "\(actual.idLibro)")
            }
            Section {
                NavigationLink("Editar libro") {
                    LibroFormView(vm: vm, libro: actual)
                }
                Button("Eliminar libro", role: .destructive) {
                    Task { if await vm.eliminar(actual) { dismiss() } }
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        LibroDetalleView(vm: LibrosViewModel(),
                         libro: Libro(idLibro: 7, titulo: "Cien años de soledad", autor: "Gabriel García Márquez", idCategoria: 1))
    }
}
