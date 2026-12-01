import SwiftUI

struct AlumnoFormView: View {
    var vm: AlumnosViewModel
    @State var alumno: Alumno
    @Environment(\.dismiss) private var dismiss

    var valido: Bool {
        !alumno.matricula.isEmpty && alumno.matricula.count <= 20 &&
        !alumno.nombre.isEmpty && alumno.nombre.count <= 40 &&
        !alumno.apellido.isEmpty && alumno.apellido.count <= 40
    }

    var body: some View {
        Form {
            Section("Matrícula (máx. 20, única)") {
                TextField("Ej. A01234567", text: $alumno.matricula)
                    .textInputAutocapitalization(.characters)
            }
            Section("Nombre (máx. 40)") {
                TextField("Ej. Luis", text: $alumno.nombre)
            }
            Section {
                TextField("Ej. Martínez", text: $alumno.apellido)
            } header: {
                Text("Apellido (máx. 40)")
            } footer: {
                Text("La matrícula no puede repetirse.")
            }

            Button("Guardar alumno") {
                Task { if await vm.guardar(alumno) { dismiss() } }
            }
            .disabled(!valido)
        }
        .navigationTitle(alumno.idAlumno == 0 ? "Nuevo alumno" : "Editar alumno")
    }
}

#Preview {
    NavigationStack {
        AlumnoFormView(vm: AlumnosViewModel(), alumno: Alumno(matricula: "", nombre: "", apellido: ""))
    }
}
