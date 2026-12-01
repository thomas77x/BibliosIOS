import SwiftUI

struct PrestamoDetalleView: View {
    var vm: PrestamosViewModel
    var prestamo: Prestamo
    @Environment(\.dismiss) private var dismiss

    var actual: Prestamo { vm.prestamos.first { $0.idPrestamo == prestamo.idPrestamo } ?? prestamo }

    var body: some View {
        let alumno = vm.alumno(actual.idAlumno)
        List {
            Section {
                LabeledContent("Estado", value: actual.fechaDevolucion == nil ? "Activo" : "Devuelto")
                LabeledContent("Libro", value: vm.titulo(actual.idLibro))
                LabeledContent("Alumno", value: "\(alumno?.nombre ?? "") \(alumno?.apellido ?? "")")
                LabeledContent("Matrícula", value: alumno?.matricula ?? "")
                LabeledContent("Bibliotecario", value: vm.nombreBibliotecario(actual.idBibliotecario))
                LabeledContent("Prestado", value: actual.fechaPrestamo)
                LabeledContent("Devolución", value: actual.fechaDevolucion ?? "Pendiente")
            } footer: {
                Text("Al registrar la devolución se envía el préstamo completo con la fecha actual.")
            }
            Section {
                if actual.fechaDevolucion == nil {
                    Button("Registrar devolución") {
                        Task { await vm.devolver(actual) }
                    }
                }
                Button("Eliminar préstamo", role: .destructive) {
                    Task { if await vm.eliminar(actual) { dismiss() } }
                }
            }
        }
        .navigationTitle("Préstamo #\(actual.idPrestamo)")
    }
}

#Preview {
    NavigationStack {
        PrestamoDetalleView(vm: PrestamosViewModel(),
                            prestamo: Prestamo(idPrestamo: 3, idLibro: 7, idAlumno: 2, idBibliotecario: 1,
                                               fechaPrestamo: "2026-11-17 10:30:00"))
    }
}
