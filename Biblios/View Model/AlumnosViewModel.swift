import Observation

@MainActor @Observable
class AlumnosViewModel {
    var alumnos: [Alumno] = []
    var error: String?

    func cargar() async {
        do {
            alumnos = try await BibliosAPI.request("getAllAlumnos")
        } catch {
            if !Task.isCancelled { self.error = error.localizedDescription }
        }
    }

    func guardar(_ alumno: Alumno) async -> Bool {
        do {
            if alumno.idAlumno == 0 {
                let _: Alumno = try await BibliosAPI.request("insertAlumno", method: "POST", body: alumno)
            } else {
                let _: Alumno = try await BibliosAPI.request("updateAlumno", method: "PUT", body: alumno)
            }
            await cargar()
            return true
        } catch {
            self.error = error.localizedDescription
            return false
        }
    }

    func eliminar(_ alumno: Alumno) async {
        do {
            let _: Mensaje = try await BibliosAPI.request("deleteAlumno?idAlumno=\(alumno.idAlumno)", method: "DELETE")
            await cargar()
        } catch {
            self.error = error.localizedDescription
        }
    }
}
