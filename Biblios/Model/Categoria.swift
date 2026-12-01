import Foundation

struct Categoria: Codable, Identifiable {
    var idCategoria: Int = 0
    var nombre: String
    var id: Int { idCategoria }
}
