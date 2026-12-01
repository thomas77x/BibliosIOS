import SwiftUI

struct LibroFormView: View {
    var vm: LibrosViewModel
    @State var libro: Libro
    @Environment(\.dismiss) private var dismiss

    var valido: Bool {
        !libro.titulo.isEmpty && libro.titulo.count <= 150 &&
        !libro.autor.isEmpty && libro.autor.count <= 100 &&
        libro.idCategoria != 0
    }

    var body: some View {
        Form {
            Section("Título (máx. 150)") {
                TextField("Ej. Cien años de soledad", text: $libro.titulo)
            }
            Section("Autor (máx. 100)") {
                TextField("Ej. Gabriel García Márquez", text: $libro.autor)
            }
            Section {
                Picker("Categoría", selection: $libro.idCategoria) {
                    Text("Selecciona una categoría").tag(0)
                    ForEach(vm.categorias) { categoria in
                        Text(categoria.nombre).tag(categoria.idCategoria)
                    }
                }
            } footer: {
                Text("Todos los campos son obligatorios. La categoría debe existir.")
            }

            Button("Guardar libro") {
                Task { if await vm.guardar(libro) { dismiss() } }
            }
            .disabled(!valido)
        }
        .navigationTitle(libro.idLibro == 0 ? "Nuevo libro" : "Editar libro")
    }
}

#Preview {
    NavigationStack {
        LibroFormView(vm: LibrosViewModel(), libro: Libro(titulo: "", autor: "", idCategoria: 0))
    }
}
