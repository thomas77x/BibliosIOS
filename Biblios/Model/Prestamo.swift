import Foundation

struct Prestamo: Codable, Identifiable {
    var idPrestamo: Int = 0
    var idLibro: Int
    var idAlumno: Int
    var idBibliotecario: Int
    var fechaPrestamo: String
    var fechaDevolucion: String?
    var id: Int { idPrestamo }
}
