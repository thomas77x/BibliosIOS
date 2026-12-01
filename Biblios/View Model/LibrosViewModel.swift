import Observation

@MainActor @Observable
class LibrosViewModel {
    var libros: [Libro] = []
    var categorias: [Categoria] = []
    var error: String?

    func cargar() async {
        do {
            libros = try await BibliosAPI.request("getAllLibros")
            categorias = try await BibliosAPI.request("getAllCategorias")
        } catch {
            if !Task.isCancelled { self.error = error.localizedDescription }
        }
    }

    func guardar(_ libro: Libro) async -> Bool {
        do {
            if libro.idLibro == 0 {
                let _: Libro = try await BibliosAPI.request("insertLibro", method: "POST", body: libro)
            } else {
                let _: Libro = try await BibliosAPI.request("updateLibro", method: "PUT", body: libro)
            }
            await cargar()
            return true
        } catch {
            self.error = error.localizedDescription
            return false
        }
    }

    func eliminar(_ libro: Libro) async -> Bool {
        do {
            let _: Mensaje = try await BibliosAPI.request("deleteLibro?idLibro=\(libro.idLibro)", method: "DELETE")
            await cargar()
            return true
        } catch {
            self.error = error.localizedDescription
            return false
        }
    }

    func nombreCategoria(_ id: Int) -> String {
        categorias.first { $0.idCategoria == id }?.nombre ?? ""
    }
}
