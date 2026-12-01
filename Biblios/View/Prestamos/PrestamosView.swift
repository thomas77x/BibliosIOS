import SwiftUI

struct PrestamosView: View {
    @State private var vm = PrestamosViewModel()
    @State private var filtro = "Todos"

    var filtrados: [Prestamo] {
        vm.prestamos.filter { prestamo in
            filtro == "Todos" ||
            (filtro == "Activos" && prestamo.fechaDevolucion == nil) ||
            (filtro == "Devueltos" && prestamo.fechaDevolucion != nil)
        }
    }

    var body: some View {
        NavigationStack {
            List {
                Picker("Filtro", selection: $filtro) {
                    Text("Todos").tag("Todos")
                    Text("Activos").tag("Activos")
                    Text("Devueltos").tag("Devueltos")
                }
                .pickerStyle(.segmented)

                ForEach(filtrados) { prestamo in
                    NavigationLink {
                        PrestamoDetalleView(vm: vm, prestamo: prestamo)
                    } label: {
                        VStack(alignment: .leading) {
                            HStack {
                                Text(vm.titulo(prestamo.idLibro))
                                Spacer()
                                Text(prestamo.fechaDevolucion == nil ? "Activo" : "Devuelto")
                                    .font(.caption)
                                    .foregroundStyle(prestamo.fechaDevolucion == nil ? .orange : .green)
                            }
                            if let alumno = vm.alumno(prestamo.idAlumno) {
                                Text("\(alumno.nombre) \(alumno.apellido) · \(alumno.matricula)")
                                    .font(.caption).foregroundStyle(.secondary)
                            }
                            Text("Prestado: \(prestamo.fechaPrestamo.prefix(16))")
                                .font(.caption).foregroundStyle(.secondary)
                            if let devolucion = prestamo.fechaDevolucion {
                                Text("Devuelto: \(devolucion.prefix(16))")
                                    .font(.caption).foregroundStyle(.secondary)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Préstamos")
            .toolbar {
                NavigationLink {
                    PrestamoFormView(vm: vm)
                } label: {
                    Image(systemName: "plus")
                }
            }
            .task { await vm.cargar() }
            .refreshable { await vm.cargar() }
        }
        .alert("No se pudo completar", isPresented: Binding(get: { vm.error != nil },
                                                            set: { _ in vm.error = nil })) {
            Button("Entendido") {}
        } message: {
            Text(vm.error ?? "")
        }
    }
}

#Preview {
    PrestamosView()
        .environment(SesionViewModel())
}
