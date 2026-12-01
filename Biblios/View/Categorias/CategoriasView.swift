import SwiftUI

struct CategoriasView: View {
    @State private var vm = CategoriasViewModel()

    var body: some View {
        NavigationStack {
            List {
                ForEach(vm.categorias) { categoria in
                    NavigationLink {
                        CategoriaFormView(vm: vm, categoria: categoria)
                    } label: {
                        VStack(alignment: .leading) {
                            Text(categoria.nombre)
                            Text("idCategoria \(categoria.idCategoria)")
                                .font(.caption).foregroundStyle(.secondary)
                        }
                    }
                }
                .onDelete { indices in
                    for i in indices {
                        let categoria = vm.categorias[i]
                        Task { await vm.eliminar(categoria) }
                    }
                }
            }
            .navigationTitle("Categorías")
            .toolbar {
                NavigationLink {
                    CategoriaFormView(vm: vm, categoria: Categoria(nombre: ""))
                } label: {
                    Image(systemName: "plus")
                }
            }
            .task { await vm.cargar() }
            .refreshable { await vm.cargar() }
        }
        .alert("No se pudo completar", isPresented: Binding(get: { vm.error != nil },
                                                            set: { _ in vm.error = nil })) {
            Button("Entendido") {}
        } message: {
            Text(vm.error ?? "")
        }
    }
}

#Preview {
    CategoriasView()
}
