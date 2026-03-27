//
//  ContentView.swift
//  Practica persistencia navegacion
//
//  Created by Equipo 3 on 11/3/26.
//

import SwiftUI

enum MenuSize: String, CaseIterable, Identifiable {
    case small = "Terror"
    case medium = "Comedia"
    case large = "Romance"
    case extraLarge = "Accion"
    
    var id: String { self.rawValue }
}

struct Pelicula: Identifiable {
    let id = UUID()
    var nombre: String
    var imagen: String
    var valoracion: Int
    var ubicacion: String
    var esFavorito: Bool = false
}

struct Usuario: Codable, Equatable {
    let nombreUsuario: String
    let password: String
}

struct Obra: Identifiable {
    let id = UUID()
    var nombre: String
    var imagen: String
    var valoracion: Int
    var ubicacion: String
    var esFavorito: Bool = false
}

struct ObraMuseo: Identifiable {
    let id = UUID()
    var nombre: String
    var imagen: String
    var ubicacion: String
    var horario: String
    var precio: String
}

struct Concierto: Identifiable {
    let id = UUID()
    var nombre: String
    var ubicacion: String
    var horario: String
    var imagen: String
}

struct VistaOnboarding: View {
    @State private var menuSize: MenuSize = .medium
    
    @State private var escalaCorazon: CGFloat = 1.0
    
    var body: some View {

        TabView {
            VistaLogin()
            
            VistaInicioTeatro()
            
            VistaObrasDeTeatro()
            
            crearPaginaPicker(titulo: "Cine", desc: "Lo mejor del septimo arte", imagen: "cine")
            
            VistaListaPeliculas()
            
            crearPagina(color: .orange, titulo: "Museos", desc: "Deleitate con las mejores obras de arte", imagen: "museo", esUltima: true)
            
            VistaIntroConciertos()
            
            VistaConciertos()
        }
        .tabViewStyle(.page)
        .indexViewStyle(.page(backgroundDisplayMode: .always))
        .ignoresSafeArea()
            
    }
    
    func crearPagina(color: Color, titulo: String, desc: String, imagen: String, esUltima: Bool = false) -> some View {
        NavigationStack {
            ZStack {
                color
                
                Image(imagen)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 900, height: 900)
                   
                
                VStack(spacing: 10) {
                    Text(titulo)
                        .font(.largeTitle)
                        .bold()
                        .foregroundStyle(.white)
                    
                    Text(desc)
                        .font(.title3)
                        .foregroundStyle(.white.opacity(0.8))
                    
                    
                    if esUltima {
                        
                        NavigationLink(destination: VistaMuseos()) {
                            Text("Empecemos")
                                .padding()
                                .background(.white)
                                .cornerRadius(10)
                                .padding(20)
                        }
                        
                    }
                }
                .padding()
            }
            .ignoresSafeArea()
        }
    }
    
    func crearPaginaPicker(titulo: String, desc: String, imagen: String) -> some View {
        ZStack {
            Image("cine")
                .opacity(0.8)
                .frame(height: 500)
            
            VStack(spacing: 10) {
                Spacer()
                
                Text(titulo)
                    .font(.largeTitle)
                    .bold()
                    .foregroundStyle(.yellow)
                
                Spacer()
                Spacer()
                
                
                Spacer()
                
                Spacer()
                
                HStack {
                    Text("Elige tu genero favorito:")
                        .foregroundColor(.yellow)
                        .font(.system(size: 20))
                        .fontWeight(.bold)
                    
                    Picker("Elige tu genero favorito", selection: $menuSize) {
                        ForEach(MenuSize.allCases) { tamaño in
                            Text(tamaño.rawValue).tag(tamaño)
                        }
                    }
                }
                Spacer()
            }
            .padding()
        }
        .ignoresSafeArea()
    }
    
}

struct VistaMuseos: View {
    @State private var museos: [ObraMuseo] =
    [
        ObraMuseo(nombre: "Aurelia Munoz", imagen: "aurelia", ubicacion: "Museo Reina Sofia", horario: "lunes y miercoles a sabados de 18:00 a 20:00 h",precio: "precio: 10 euros" ),
        ObraMuseo(nombre: "Fotosintesis atlantica", imagen: "fotosintesis", ubicacion: "Real Jardin Botanico", horario: "martes de 10:00 a 13:00 h", precio: "precio: entrada gratis"),
        ObraMuseo(nombre: "Pulgar", imagen: "pulgar", ubicacion: "Matadero Madrid", horario: "martes a jueves de 17:00 a 21:00 h", precio: "precio: 5 euros"),
        ObraMuseo(nombre: "Noches y dias", imagen: "noches y dias", ubicacion: "Palacio de Liria", horario: "martes a jueves de 16:00 a 18:30 h", precio: "precio: 7 euros")
        
    ]
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(museos) { museo in
                    NavigationLink(destination: VistaDetalleMuseos(museo: museo)) {
                        VStack(alignment: .leading) {
                            Text(museo.nombre)
                                .font(.headline)
                            Text(museo.ubicacion)
                                .font(.subheadline)
                        }
                    }
                }
            }
        }
        .navigationTitle("Exposiciones")
    }
}

struct VistaDetalleMuseos: View {
    var museo: ObraMuseo
    
    var body: some View {
        VStack(alignment: .leading) {
            Image(museo.imagen)
                .resizable()
                .scaledToFit()
                .frame(width: 400)
            Text(museo.nombre)
                .fontWeight(.bold)
            Text(museo.horario)
            Text(museo.precio)
        }
    }
}

struct VistaListaPeliculas: View {
    private var peliculas: [Pelicula] =
    [
        Pelicula(nombre: "Star Wars", imagen: "star wars", valoracion: 5, ubicacion: "Cines Renoir Retiro"),
        Pelicula(nombre: "El Rey León", imagen: "rey leon", valoracion: 5, ubicacion: "Cinesa Proyecciones"),
        Pelicula(nombre: "Scream 7", imagen: "scream 7", valoracion: 4, ubicacion: "Cine Yelmo"),
        Pelicula(nombre: "Cumbres Borrascosas", imagen: "cumbres", valoracion: 3, ubicacion: "Cines Conde Duque"),
        Pelicula(nombre: "Goat", imagen: "goat", valoracion: 4, ubicacion: "Cinesa Mendez Alvaro")
    ]
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(peliculas) { pelicula in
                    TarjetaPeliculas(pelicula: pelicula)
                }
            }
            .navigationTitle("Películas")
        }
    }
}

struct TarjetaPeliculas: View {
    var pelicula: Pelicula
    
    @State private var esPelicula = false
    
    var body: some View {
        HStack(spacing: 10) {
            Image(pelicula.imagen)
                .resizable()
                .scaledToFit()
                .frame(width: 100)
            
            VStack(alignment: .leading, spacing: 5) {
                Text(pelicula.nombre)
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.brown)
                
                Text(pelicula.ubicacion)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.gray)
                
                HStack(spacing:4) {
                    Image(systemName: "star.fill")
                        .foregroundStyle(.orange)
                        .font(.caption)
                    Text("\(pelicula.valoracion)")
                        .font(.subheadline)
                        .fontWeight(.bold)
                }
            }
            
            Spacer()
            
            Image(systemName: esPelicula ? "heart.fill" : "heart")
                .foregroundStyle(.blue)
                .font(.title3)
                .onTapGesture {
                    esPelicula.toggle()
            }
        }
        .frame(maxWidth: .infinity)
        .padding(10)
        .background(Color.white)
        .cornerRadius(15)
        .shadow(radius: 5)

    }
}


    
struct VistaPuntuacion: View {
    @Binding var puntuacion: Int
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text("Tu valoracion:")
                    .font(.headline)
                    
                Spacer()
                
                if puntuacion > 0 {
                    Button("Borrar") {
                        puntuacion = 0
                    }
                    .font(.caption)
                    .foregroundStyle(.red)
                                     
                }
            }
            
            // MARK: Estrellitas de puntuacion
            HStack {
                ForEach(1...5, id: \.self) { numero in
                    Image(systemName: numero <= puntuacion ? "star.fill" : "star")
                    .foregroundStyle(numero <= puntuacion ? .yellow :.gray.opacity(0.3))
                    .font(.title2)
                    .contentTransition(.symbolEffect(.replace))
                    .onTapGesture {
                        puntuacion = numero
                    }
                }
            }
        }
    }
}

struct VistaLogin: View {
    
    @Environment(AppManager.self) var manager
    
    @State private var nombreUsuario = ""
    @State private var password = ""
    @State private var mostrarError = false
    
    var body: some View {
        ZStack {
            Image("artes")
                .resizable()
                .aspectRatio(contentMode: .fit)
            
//                .frame(width: 100, height: 200)
            
            VStack(spacing: 20) {
                
                Text("Bienvenido")
                    .font(.title)
                    .bold()
                    .foregroundStyle(.orange)
                    .font(.system(size: 60))
                
                TextField("Usuario", text: $nombreUsuario)
                    .textFieldStyle(.roundedBorder)
                    .textInputAutocapitalization(.never)
                
                SecureField("Contraseña", text: $password)
                    .textFieldStyle(.roundedBorder)
                
                if mostrarError {
                    Text("Por favor rellena ambos campos")
                        .foregroundColor(.red)
                }
                
                Button {
                    if nombreUsuario.isEmpty || password.isEmpty {
                        mostrarError = true
                    } else {
                        mostrarError = false
                        manager.registrarOIniciarSesion(nombreUsuario: nombreUsuario, pass: password)
                    }
                } label: {
                    Text("Acceder")
                        .padding()
                        .foregroundStyle(.white)
                        .background(.red)
                        .cornerRadius(20)
                }
                

            }
        }
        .ignoresSafeArea()
    }
}
   
struct VistaObrasDeTeatro: View {
    @State private var obras: [Obra] =
    [
        Obra(nombre: "Un Dios Salvaje", imagen: "undios", valoracion: 3, ubicacion: "Teatro Alcazar"),
        Obra(nombre: "El Rey León", imagen: "reyleon", valoracion: 5, ubicacion: "Teatro Alcazar"),
        Obra(nombre: "Jose Maria Pou: Gigante", imagen: "gigante", valoracion: 4, ubicacion: "Teatro Bellas Artes"),
        Obra(nombre: "Amparo Larranaga: Victoria", imagen: "victoria", valoracion: 3, ubicacion: "Teatro Figaro"),
        Obra(nombre: "Corta el cable rojo", imagen: "cablerojo", valoracion: 4, ubicacion: "Pequeño Teatro Gran Via")
    ]
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(obras) { obra in
                    TarjetaObras(obra: obra)
                }
            }
            .navigationTitle("Obras de teatro")
        }
    }
}

struct TarjetaObras: View {
    var obra: Obra
    
    @State private var esObra = false
    
    var body: some View {
        HStack(spacing: 10) {
            Image(obra.imagen)
                .resizable()
                .scaledToFit()
                .frame(width: 100)
            
            VStack(alignment: .leading, spacing: 5) {
                Text(obra.nombre)
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.brown)
                
                Text(obra.ubicacion)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.gray)
                
                HStack(spacing:4) {
                    Image(systemName: "star.fill")
                        .foregroundStyle(.orange)
                        .font(.caption)
                    Text("\(obra.valoracion)")
                        .font(.subheadline)
                        .fontWeight(.bold)
                }
            }
            
            Spacer()
            
            Image(systemName: esObra ? "heart.fill" : "heart")
                .foregroundStyle(.blue)
                .font(.title3)
                .onTapGesture {
                    esObra.toggle()
            }
        }
        .frame(maxWidth: .infinity)
        .padding(10)
        .background(Color.white)
        .cornerRadius(15)
        .shadow(radius: 5)

    }
}

struct VistaDetalleObrasDeTeatro: View {
    @Binding var obra: Obra
    @State private var escalaCorazon = 1.0
    
    var body: some View {
        VStack(spacing: 10) {
            ZStack(alignment: .bottomTrailing) {
                Image(obra.imagen)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                
                // MARK: boton corazon
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        obra.esFavorito.toggle()
                    }
                    
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.3, blendDuration: 0)) {
                        escalaCorazon = 1.4
                    }
                    
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                        withAnimation(.spring(response: 0.3, dampingFraction:0.3, blendDuration: 0)) {
                            escalaCorazon = 1.0
                        }
                    }
                } label: {
                    Image(systemName: obra.esFavorito ? "heart.fill" : "heart")
                        .font(.largeTitle)
                        .foregroundStyle(obra.esFavorito ? .red : .purple)
                        .padding()
                        .background(.thinMaterial)
                        .clipShape(Circle())
                        .padding()
                }
            }
            VStack(alignment: .leading, spacing: 15) {
                Text(obra.nombre)
                    .font(.largeTitle)
                    .bold()
                                
                Divider()
                
                VistaPuntuacion(puntuacion: $obra.valoracion)
            }
            .padding()
        }
    }
}

struct VistaIntroConciertos: View {
    
    var body: some View {
        ZStack {
            LinearGradient(
                    gradient: Gradient(colors: [.red, .orange]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
//            Color.red.ignoresSafeArea()
            Image("music")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 900, height: 400)
            
            VStack(spacing: 6) {
                Text("Música")
                    .padding(.top, 40)
                    .font(.largeTitle)
                    .bold()
                    .foregroundStyle(.black)
                

                let parrafo =
                "Descubre los mejores conciertos en Madrid"
                Text(parrafo)
                    .lineLimit(3)
                    .multilineTextAlignment(.center)
                    
                
                Spacer()
            }
        }
    }
}

struct VistaInicioTeatro: View {
    var body: some View {
        let titulo = "Teatro"
        let frase = "Ve lo mejor del teatro en Madrid"
        ZStack {
           
            Image("teatro")
            
            VStack {
                Text(titulo)
                    .font(.largeTitle)
                    .bold()
                    .foregroundStyle(.white)

                     Text(frase)
                    .font(.title2)
                    .foregroundStyle(.white)
                    .padding()
            }
        }
        .ignoresSafeArea(.all)
    }
}

struct VistaConciertos: View {
    @State private var conciertos: [Concierto] =
    
    [
        Concierto(nombre: "Blue & Roots Jam Session", ubicacion: "Intruso Bar", horario: "23:30 h", imagen: "blues"),
        Concierto(nombre: "Brotar Livia", ubicacion: "Cafe Central", horario: "de 20:00 a 22:00 h", imagen: "brotar"),
        Concierto(nombre: "Candela Gomez", ubicacion: "Clamores", horario: "20:30 h", imagen: "candela"),
        Concierto(nombre: "Shawn James", ubicacion: "Teatro Eslava", horario: "20:30 h", imagen: "shawn")
    ]
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(conciertos) { concierto in
                    TarjetaConciertos(concierto: concierto)
                }
            }
            .navigationTitle("Conciertos")
        }
    }
    
    struct TarjetaConciertos : View {
        var concierto: Concierto
        
        @State private var esConcierto = false
        
        var body: some View {
            HStack(spacing: 10) {
                Image(concierto.imagen)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100)
                
                VStack(alignment: .leading, spacing: 5) {
                    Text(concierto.nombre)
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundStyle(.brown)
                    
                    Text(concierto.ubicacion)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundStyle(.gray)
                }
                
                Spacer()
                
                Image(systemName: esConcierto ? "heart.fill" : "heart")
                    .foregroundStyle(.blue)
                    .font(.title3)
                    .onTapGesture {
                        esConcierto.toggle()
                    }
            }
            .frame(maxWidth: .infinity)
            .padding(10)
            .background(Color.white)
            .cornerRadius(15)
            .shadow(radius: 5)
            
        }
    }
    struct VistaDetalleConciertos: View {
        var concierto: Concierto
        
        var body: some View {
            VStack(alignment: .leading) {
                Image(concierto.imagen)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 300)
                Text(concierto.nombre)
            }
        }
    }
}
                
@Observable
class AppManager {
            
    enum EstadoApp {
       case onboarding
       case auth
       case principal
    }
    
    var usuarioActual: Usuario?
    var haVistoOnboarding: Bool = false
        
    var pantallaActual: EstadoApp {
        if !haVistoOnboarding { return .onboarding}
        if usuarioActual == nil { return .auth }
        return .principal
                
        }
        
    private let claveOnboarding = "ha_Visto_Onboarding"
    private let claveUsuario = "usuario_guardado"
    private let claveItems = "items_guardados"
        
    init() {
        cargarDatos()
    }
        
    private func cargarDatos() {
        haVistoOnboarding = UserDefaults.standard.bool(forKey: claveOnboarding)
        
        if let data = UserDefaults.standard.data(forKey: claveUsuario),
           let usuario = try? JSONDecoder().decode(Usuario.self, from: data) {
            usuarioActual = usuario
        }
    }
     
    func terminarOnboarding() {
        haVistoOnboarding = true
        UserDefaults.standard.set(haVistoOnboarding, forKey: claveOnboarding)
    }

    func registrarOIniciarSesion(nombreUsuario: String, pass: String) {
        let nuevoUsuario = Usuario(nombreUsuario: nombreUsuario, password: pass)
        usuarioActual = nuevoUsuario
        
        if let data = try? JSONEncoder().encode(nuevoUsuario) {
            UserDefaults.standard.set(data, forKey: claveUsuario)
        }
    }
}

struct SelectorDeVista: View {
    @Environment(AppManager.self) var manager
    
    var body: some View {
        
        Group {
            switch manager.pantallaActual {
            case .onboarding:
                VistaOnboarding()
            case .auth:
                VistaLogin()
            case .principal:
                VistaPrincipal()
            }
        }
        .animation(.easeOut, value: manager.pantallaActual)
    }
}

struct VistaPrincipal: View {
    
    var body: some View {
        
    }
}


#Preview("1. Onboarding") {
    
    let manager = AppManager()
    manager.haVistoOnboarding = false
    manager.usuarioActual = nil
    
    return VistaOnboarding()
        .environment(manager)
}

#Preview("2.Login") {
    let manager = AppManager()
    manager.haVistoOnboarding = true
    manager.usuarioActual = nil
    
//    return SelectorDeVista()
//        .environment(manager)
    return VistaLogin()
        .environment(manager)
}
