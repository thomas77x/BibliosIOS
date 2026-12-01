import Foundation

struct Libro: Codable, Identifiable {
    var idLibro: Int = 0
    var titulo: String
    var autor: String
    var idCategoria: Int
    var id: Int { idLibro }
}
