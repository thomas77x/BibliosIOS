import Foundation

struct Bibliotecario: Codable, Identifiable {
    var idBibliotecario: Int = 0
    var nombre: String
    var apellido: String
    var usuario: String
    var password: String?
    var id: Int { idBibliotecario }
}

struct Login: Codable {
    let usuario: String
    let password: String
}
