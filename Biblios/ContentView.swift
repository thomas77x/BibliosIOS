import SwiftUI

struct ContentView: View {
    @State private var sesion = SesionViewModel()

    var body: some View {
        Group {
            if !sesion.conectado {
                ArranqueView()
            } else if sesion.bibliotecario == nil {
                LoginView()
            } else {
                HomeView()
            }
        }
        .environment(sesion)
    }
}

struct ArranqueView: View {
    @Environment(SesionViewModel.self) private var sesion

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "book.closed")
                .font(.largeTitle)
                .foregroundStyle(.white)
                .padding(20)
                .background(.tint, in: .rect(cornerRadius: 16))
            Text("Biblios").font(.largeTitle).bold()

            if let error = sesion.error {
                Text(error).foregroundStyle(.red)
                Button("Reintentar") { Task { await sesion.despertarServidor() } }
                    .buttonStyle(.borderedProminent)
            } else {
                ProgressView()
                Text("Conectando con el servidor…").bold()
                Text("La primera vez puede tardar entre 30 y 60 segundos mientras el servicio despierta.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
        .multilineTextAlignment(.center)
        .padding(32)
        .task { await sesion.despertarServidor() }
    }
}

#Preview {
    ContentView()
}
