import SwiftUI

struct BibliotecarioFormView: View {
    var vm: BibliotecariosViewModel
    @State var bibliotecario: Bibliotecario
    @State private var password = ""
    @Environment(\.dismiss) private var dismiss

    var valido: Bool {
        !bibliotecario.nombre.isEmpty && bibliotecario.nombre.count <= 40 &&
        !bibliotecario.apellido.isEmpty && bibliotecario.apellido.count <= 40 &&
        !bibliotecario.usuario.isEmpty && bibliotecario.usuario.count <= 100 &&
        !password.isEmpty && password.count <= 100
    }

    var body: some View {
        Form {
            Section("Nombre (máx. 40)") {
                TextField("Ej. María", text: $bibliotecario.nombre)
            }
            Section("Apellido (máx. 40)") {
                TextField("Ej. López", text: $bibliotecario.apellido)
            }
            Section("Usuario (máx. 100, único)") {
                TextField("Ej. mlopez", text: $bibliotecario.usuario)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
            }
            Section {
                SecureField("Contraseña", text: $password)
            } header: {
                Text("Contraseña (máx. 100)")
            } footer: {
                Text("Al editar un bibliotecario hay que volver a enviar la contraseña.")
            }

            Button("Guardar bibliotecario") {
                bibliotecario.password = password
                Task { if await vm.guardar(bibliotecario) { dismiss() } }
            }
            .disabled(!valido)
        }
        .navigationTitle(bibliotecario.idBibliotecario == 0 ? "Nuevo bibliotecario" : "Editar bibliotecario")
    }
}

#Preview {
    NavigationStack {
        BibliotecarioFormView(vm: BibliotecariosViewModel(),
                              bibliotecario: Bibliotecario(nombre: "", apellido: "", usuario: ""))
    }
}
