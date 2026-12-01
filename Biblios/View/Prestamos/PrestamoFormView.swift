import SwiftUI

struct PrestamoFormView: View {
    var vm: PrestamosViewModel
    @Environment(SesionViewModel.self) private var sesion
    @Environment(\.dismiss) private var dismiss
    @State private var idLibro = 0
    @State private var idAlumno = 0
    @State private var fecha = Date()

    var body: some View {
        Form {
            Picker("Libro", selection: $idLibro) {
                Text("Selecciona un libro").tag(0)
                ForEach(vm.libros) { libro in
                    Text(libro.titulo).tag(libro.idLibro)
                }
            }
            Picker("Alumno", selection: $idAlumno) {
                Text("Selecciona un alumno").tag(0)
                ForEach(vm.alumnos) { alumno in
                    Text("\(alumno.nombre) \(alumno.apellido)").tag(alumno.idAlumno)
                }
            }
            DatePicker("Fecha de préstamo", selection: $fecha)
            Section {
                LabeledContent("Bibliotecario (sesión)",
                               value: "\(sesion.bibliotecario?.nombre ?? "") \(sesion.bibliotecario?.apellido ?? "")")
            } footer: {
                Text("El préstamo se crea sin fecha de devolución.")
            }

            Button("Registrar préstamo") {
                let prestamo = Prestamo(idLibro: idLibro,
                                        idAlumno: idAlumno,
                                        idBibliotecario: sesion.bibliotecario?.idBibliotecario ?? 0,
                                        fechaPrestamo: fechaAPI(fecha),
                                        fechaDevolucion: nil)
                Task { if await vm.guardar(prestamo) { dismiss() } }
            }
            .disabled(idLibro == 0 || idAlumno == 0)
        }
        .navigationTitle("Nuevo préstamo")
    }
}

#Preview {
    NavigationStack {
        PrestamoFormView(vm: PrestamosViewModel())
            .environment(SesionViewModel())
    }
}
