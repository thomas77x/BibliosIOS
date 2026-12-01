import SwiftUI

struct LibrosView: View {
    @State private var vm = LibrosViewModel()
    @State private var busqueda = ""
    @State private var filtro = 0

    var filtrados: [Libro] {
        vm.libros.filter { libro in
            (filtro == 0 || libro.idCategoria == filtro) &&
            (busqueda.isEmpty || libro.titulo.localizedCaseInsensitiveContains(busqueda)
                              || libro.autor.localizedCaseInsensitiveContains(busqueda))
        }
    }

    var body: some View {
        NavigationStack {
            List {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        Button("Todas") { filtro = 0 }
                            .buttonStyle(.bordered)
                            .tint(filtro == 0 ? .accentColor : .gray)
                        ForEach(vm.categorias) { categoria in
                            Button(categoria.nombre) { filtro = categoria.idCategoria }
                                .buttonStyle(.bordered)
                                .tint(filtro == categoria.idCategoria ? .accentColor : .gray)
                        }
                    }
                }

                ForEach(filtrados) { libro in
                    NavigationLink {
                        LibroDetalleView(vm: vm, libro: libro)
                    } label: {
                        VStack(alignment: .leading) {
                            Text(libro.titulo)
                            Text("\(libro.autor) · \(vm.nombreCategoria(libro.idCategoria))")
                                .font(.caption).foregroundStyle(.secondary)
                        }
                    }
                }
            }
            .navigationTitle("Libros")
            .searchable(text: $busqueda, prompt: "Buscar título o autor")
            .toolbar {
                NavigationLink {
                    LibroFormView(vm: vm, libro: Libro(titulo: "", autor: "", idCategoria: 0))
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
    LibrosView()
}
