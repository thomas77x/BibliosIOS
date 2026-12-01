import SwiftUI

struct BibliotecariosView: View {
    var vm: BibliotecariosViewModel

    var body: some View {
        List {
            ForEach(vm.bibliotecarios) { bibliotecario in
                NavigationLink {
                    BibliotecarioFormView(vm: vm, bibliotecario: bibliotecario)
                } label: {
                    VStack(alignment: .leading) {
                        Text("\(bibliotecario.nombre) \(bibliotecario.apellido)")
                        Text("@\(bibliotecario.usuario)")
                            .font(.caption).foregroundStyle(.secondary)
                    }
                }
            }
            .onDelete { indices in
                for i in indices {
                    let bibliotecario = vm.bibliotecarios[i]
                    Task { await vm.eliminar(bibliotecario) }
                }
            }
        }
        .navigationTitle("Bibliotecarios")
        .toolbar {
            NavigationLink {
                BibliotecarioFormView(vm: vm, bibliotecario: Bibliotecario(nombre: "", apellido: "", usuario: ""))
            } label: {
                Image(systemName: "plus")
            }
        }
        .task { await vm.cargar() }
        .refreshable { await vm.cargar() }
    }
}

#Preview {
    NavigationStack {
        BibliotecariosView(vm: BibliotecariosViewModel())
    }
}
