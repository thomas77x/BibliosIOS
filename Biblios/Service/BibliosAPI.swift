import Foundation

struct Mensaje: Codable {
    let result: String
}

struct APIError: LocalizedError {
    let mensaje: String
    var errorDescription: String? { mensaje }
}

enum BibliosAPI {
    static let baseURL = "https://biblios-p56q.onrender.com/api/biblioteca"

    static func request<T: Decodable>(_ path: String,
                                      method: String = "GET",
                                      body: (any Encodable)? = nil) async throws -> T {
        var req = URLRequest(url: URL(string: "\(baseURL)/\(path)")!)
        req.httpMethod = method
        req.timeoutInterval = 90
        if let body {
            req.setValue("application/json", forHTTPHeaderField: "Content-Type")
            req.httpBody = try JSONEncoder().encode(body)
        }
        let (data, response) = try await URLSession.shared.data(for: req)
        let status = (response as? HTTPURLResponse)?.statusCode ?? 0
        guard (200..<300).contains(status) else {
            let msg = (try? JSONDecoder().decode(Mensaje.self, from: data))?.result
            throw APIError(mensaje: msg ?? "Error \(status)")
        }
        return try JSONDecoder().decode(T.self, from: data)
    }
}

func fechaAPI(_ date: Date) -> String {
    let f = DateFormatter()
    f.locale = Locale(identifier: "en_US_POSIX")
    f.dateFormat = "yyyy-MM-dd HH:mm:ss"
    return f.string(from: date)
}
