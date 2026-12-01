import SwiftUI

struct CategoriaFormView: View {
    var vm: CategoriasViewModel
    @State var categoria: Categoria
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        Form {
            Section {
                TextField("Ej. Poesía", text: $categoria.nombre)
            } header: {
                Text("Nombre (máx. 50, único)")
            } footer: {
                Text("El nombre no puede repetirse.")
            }

            Button("Guardar categoría") {
                Task { if await vm.guardar(categoria) { dismiss() } }
            }
            .disabled(categoria.nombre.isEmpty || categoria.nombre.count > 50)
        }
        .navigationTitle(categoria.idCategoria == 0 ? "Nueva categoría" : "Editar categoría")
    }
}

#Preview {
    NavigationStack {
        CategoriaFormView(vm: CategoriasViewModel(), categoria: Categoria(nombre: ""))
    }
}
