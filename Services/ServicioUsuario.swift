import Foundation
import CryptoKit

enum ServicioError: Error {
    case mensaje(String)
}

final class ServicioUsuario {

    private let repo = RepositorioUsuario.shared

    // HASH
    static func hashPassword(_ password: String) -> String {
        let digest = SHA256.hash(data: Data(password.utf8))
        return digest.map { String(format: "%02x", $0) }.joined()
    }

    // REGISTRAR
    func registrarUsuario(
        _ vm: UsuarioVM,
        completion: @escaping (Result<Usuario, ServicioError>) -> Void
    ) {
        let hash = ServicioUsuario.hashPassword(vm.contrasena)

        let usuario = Usuario(
            nombreUsuario: vm.loginUsuario,
            email: vm.email,
            contrasenaHash: hash
        )

        repo.existeUsuario(login: usuario.nombreUsuario, email: usuario.email) { existe in
            if existe {
                completion(.failure(.mensaje("El usuario o email ya existe")))
                return
            }

            self.repo.agregarUsuario(usuario) { error in
                if let _ = error {
                    completion(.failure(.mensaje("Error al registrar usuario")))
                } else {
                    completion(.success(usuario))
                }
            }
        }
    }

    // LOGIN (verifica + obtiene usuario)
    func verificarUsuario(
        loginOrEmail: String,
        contrasena: String,
        completion: @escaping (Usuario?) -> Void
    ) {
        repo.obtenerUsuario(loginOrEmail: loginOrEmail) { usuario in
            guard let u = usuario else {
                completion(nil)
                return
            }

            let hash = ServicioUsuario.hashPassword(contrasena)
            completion(u.contrasenaHash == hash ? u : nil)
        }
    }

    // SESIÓN
    func iniciarSesion(usuario: Usuario) {
        UserDefaults.standard.set(true, forKey: "estaLogueado")
        UserDefaults.standard.set(usuario.nombreUsuario, forKey: "usuarioLogueado")
        UserDefaults.standard.set(usuario.email, forKey: "usuarioLogueado")
    }

    func cerrarSesion() {
        UserDefaults.standard.set(false, forKey: "estaLogueado")
        UserDefaults.standard.removeObject(forKey: "usuarioLogueado")
        UserDefaults.standard.removeObject(forKey: "usuarioEmail")
    }
}

