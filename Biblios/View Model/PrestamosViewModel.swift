import Foundation
import Observation

@MainActor @Observable
class PrestamosViewModel {
    var prestamos: [Prestamo] = []
    var libros: [Libro] = []
    var alumnos: [Alumno] = []
    var bibliotecarios: [Bibliotecario] = []
    var error: String?

    func cargar() async {
        do {
            prestamos = try await BibliosAPI.request("getAllPrestamos")
            libros = try await BibliosAPI.request("getAllLibros")
            alumnos = try await BibliosAPI.request("getAllAlumnos")
            bibliotecarios = try await BibliosAPI.request("getAllBibliotecarios")
        } catch {
            if !Task.isCancelled { self.error = error.localizedDescription }
        }
    }

    func guardar(_ prestamo: Prestamo) async -> Bool {
        do {
            if prestamo.idPrestamo == 0 {
                let _: Prestamo = try await BibliosAPI.request("insertPrestamo", method: "POST", body: prestamo)
            } else {
                let _: Prestamo = try await BibliosAPI.request("updatePrestamo", method: "PUT", body: prestamo)
            }
            await cargar()
            return true
        } catch {
            self.error = error.localizedDescription
            return false
        }
    }

    func devolver(_ prestamo: Prestamo) async {
        var devuelto = prestamo
        devuelto.fechaDevolucion = fechaAPI(Date())
        _ = await guardar(devuelto)
    }

    func eliminar(_ prestamo: Prestamo) async -> Bool {
        do {
            let _: Mensaje = try await BibliosAPI.request("deletePrestamo?idPrestamo=\(prestamo.idPrestamo)", method: "DELETE")
            await cargar()
            return true
        } catch {
            self.error = error.localizedDescription
            return false
        }
    }

    func titulo(_ idLibro: Int) -> String {
        libros.first { $0.idLibro == idLibro }?.titulo ?? "Libro \(idLibro)"
    }

    func alumno(_ idAlumno: Int) -> Alumno? {
        alumnos.first { $0.idAlumno == idAlumno }
    }

    func nombreBibliotecario(_ id: Int) -> String {
        guard let b = bibliotecarios.first(where: { $0.idBibliotecario == id }) else { return "" }
        return "\(b.nombre) \(b.apellido)"
    }
}
