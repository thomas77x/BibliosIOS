import Foundation

struct Alumno: Codable, Identifiable {
    var idAlumno: Int = 0
    var matricula: String
    var nombre: String
    var apellido: String
    var id: Int { idAlumno }
}
