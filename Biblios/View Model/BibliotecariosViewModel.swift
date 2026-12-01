import Observation

@MainActor @Observable
class BibliotecariosViewModel {
    var bibliotecarios: [Bibliotecario] = []
    var error: String?

    func cargar() async {
        do {
            bibliotecarios = try await BibliosAPI.request("getAllBibliotecarios")
        } catch {
            if !Task.isCancelled { self.error = error.localizedDescription }
        }
    }

    func guardar(_ bibliotecario: Bibliotecario) async -> Bool {
        do {
            if bibliotecario.idBibliotecario == 0 {
                let _: Bibliotecario = try await BibliosAPI.request("insertBibliotecario", method: "POST", body: bibliotecario)
            } else {
                let _: Bibliotecario = try await BibliosAPI.request("updateBibliotecario", method: "PUT", body: bibliotecario)
            }
            await cargar()
            return true
        } catch {
            self.error = error.localizedDescription
            return false
        }
    }

    func eliminar(_ bibliotecario: Bibliotecario) async {
        do {
            let _: Mensaje = try await BibliosAPI.request("deleteBibliotecario?idBibliotecario=\(bibliotecario.idBibliotecario)", method: "DELETE")
            await cargar()
        } catch {
            self.error = error.localizedDescription
        }
    }
}
