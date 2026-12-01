import SwiftUI

struct LoginView: View {
    @Environment(SesionViewModel.self) private var sesion
    @State private var usuario = ""
    @State private var password = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Image(systemName: "book.closed")
                .font(.title)
                .foregroundStyle(.white)
                .padding(12)
                .background(.tint, in: .rect(cornerRadius: 12))
            Text("Iniciar sesión").font(.largeTitle).bold()
            Text("Accede con tu usuario de bibliotecario").foregroundStyle(.secondary)

            if let error = sesion.error {
                Label(error, systemImage: "exclamationmark.circle").foregroundStyle(.red)
            }

            TextField("Usuario", text: $usuario)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .textFieldStyle(.roundedBorder)
            SecureField("Contraseña", text: $password)
                .textFieldStyle(.roundedBorder)

            Button {
                Task { await sesion.login(usuario: usuario, password: password) }
            } label: {
                Text(sesion.error == nil ? "Entrar" : "Intentar de nuevo")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .disabled(usuario.isEmpty || password.isEmpty || sesion.cargando)

            Spacer()
        }
        .padding()
    }
}

#Preview {
    LoginView()
        .environment(SesionViewModel())
}
