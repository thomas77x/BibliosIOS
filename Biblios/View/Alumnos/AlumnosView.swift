import SwiftUI

struct AlumnosView: View {
    @State private var vm = AlumnosViewModel()
    @State private var busqueda = ""

    var filtrados: [Alumno] {
        vm.alumnos.filter { alumno in
            busqueda.isEmpty || "\(alumno.nombre) \(alumno.apellido) \(alumno.matricula)"
                .localizedCaseInsensitiveContains(busqueda)
        }
    }

    var body: some View {
        NavigationStack {
            List {
                ForEach(filtrados) { alumno in
                    NavigationLink {
                        AlumnoFormView(vm: vm, alumno: alumno)
                    } label: {
                        VStack(alignment: .leading) {
                            Text("\(alumno.nombre) \(alumno.apellido)")
                            Text("Matrícula \(alumno.matricula)")
                                .font(.caption).foregroundStyle(.secondary)
                        }
                    }
                }
                .onDelete { indices in
                    for i in indices {
                        let alumno = filtrados[i]
                        Task { await vm.eliminar(alumno) }
                    }
                }
            }
            .navigationTitle("Alumnos")
            .searchable(text: $busqueda, prompt: "Buscar nombre o matrícula")
            .toolbar {
                NavigationLink {
                    AlumnoFormView(vm: vm, alumno: Alumno(matricula: "", nombre: "", apellido: ""))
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
    AlumnosView()
}
