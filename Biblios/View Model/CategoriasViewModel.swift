import Observation

@MainActor @Observable
class CategoriasViewModel {
    var categorias: [Categoria] = []
    var error: String?

    func cargar() async {
        do {
            categorias = try await BibliosAPI.request("getAllCategorias")
        } catch {
            if !Task.isCancelled { self.error = error.localizedDescription }
        }
    }

    func guardar(_ categoria: Categoria) async -> Bool {
        do {
            if categoria.idCategoria == 0 {
                let _: Categoria = try await BibliosAPI.request("insertCategoria", method: "POST", body: categoria)
            } else {
                let _: Categoria = try await BibliosAPI.request("updateCategoria", method: "PUT", body: categoria)
            }
            await cargar()
            return true
        } catch {
            self.error = error.localizedDescription
            return false
        }
    }

    func eliminar(_ categoria: Categoria) async {
        do {
            let _: Mensaje = try await BibliosAPI.request("deleteCategoria?idCategoria=\(categoria.idCategoria)", method: "DELETE")
            await cargar()
        } catch {
            self.error = error.localizedDescription
        }
    }
}
