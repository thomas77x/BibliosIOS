import SwiftUI

struct MasView: View {
    @Environment(SesionViewModel.self) private var sesion
    @State private var vm = BibliotecariosViewModel()
    
    var body: some View {
        NavigationStack {
            List {
                if let yo = sesion.bibliotecario {
                    Section {
                        VStack(alignment: .leading) {
                            Text("\(yo.nombre) \(yo.apellido)").font(.headline)
                            Text("@\(yo.usuario) · idBibliotecario \(yo.idBibliotecario)")
                                .font(.caption).foregroundStyle(.secondary)
                        }
                    }
                }
                Section {
                    NavigationLink {
                        BibliotecariosView(vm: vm)
                    } label: {
                        VStack(alignment: .leading) {
                            Text("Bibliotecarios")
                            Text("Administrar cuentas del personal")
                                .font(.caption).foregroundStyle(.secondary)
                        }
                    }
                    LabeledContent("Servidor", value: "biblios-p56q.onrender.com")
                }
                Button("Cerrar sesión", role: .destructive) {
                    sesion.cerrarSesion()
                }
            }
            .navigationTitle("Más")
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
    MasView()
        .environment(SesionViewModel())
}
