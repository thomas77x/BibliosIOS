import Observation

@MainActor @Observable
class SesionViewModel {
    var conectado = false
    var bibliotecario: Bibliotecario?
    var cargando = false
    var error: String?

    func despertarServidor() async {
        error = nil
        do {
            let _: [Categoria] = try await BibliosAPI.request("getAllCategorias")
            conectado = true
        } catch {
            self.error = error.localizedDescription
        }
    }

    func login(usuario: String, password: String) async {
        cargando = true
        error = nil
        do {
            bibliotecario = try await BibliosAPI.request("login", method: "POST",
                                                         body: Login(usuario: usuario, password: password))
        } catch {
            self.error = error.localizedDescription
        }
        cargando = false
    }

    func cerrarSesion() {
        bibliotecario = nil
    }
}
