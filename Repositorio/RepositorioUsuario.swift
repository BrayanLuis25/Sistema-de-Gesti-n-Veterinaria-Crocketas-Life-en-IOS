import Foundation
import FirebaseFirestore

final class RepositorioUsuario{

    static let shared = RepositorioUsuario()
    private let db = Firestore.firestore()
    private init() {}

    // Agregar usuario (POST) con callback de error
    func agregarUsuario(_ usuario: Usuario, completion: @escaping (Error?) -> Void) {
        //agregar usuario cualquiera
        let data: [String: Any] = [
            "nombreUsuario": usuario.nombreUsuario,
            "email": usuario.email,
            "contrasenaHash": usuario.contrasenaHash,
            "fechaCreacion": Timestamp(date: usuario.fechaCreacion),
            "estadoUsuario": usuario.estadoUsuario
        ]
        db.collection("usuarios").addDocument(data: data, completion: completion)
    }

    // Verificar si existe usuario por login o email
    func existeUsuario(login: String, email: String, completion: @escaping (Bool) -> Void) {
        db.collection("usuarios")
            .whereFilter(
                Filter.orFilter([
                    Filter.whereField("nombreUsuario", isEqualTo: login),
                    Filter.whereField("email", isEqualTo: email)
                ])
            )
            .getDocuments { snapshot, _ in
                completion(!(snapshot?.documents.isEmpty ?? true))
            }
    }

    // Obtener usuario por login o email (GET)
    func obtenerUsuario(loginOrEmail: String, completion: @escaping (Usuario?) -> Void) {
        db.collection("usuarios")
            .whereFilter(
                Filter.orFilter([
                    Filter.whereField("nombreUsuario", isEqualTo: loginOrEmail),
                    Filter.whereField("email", isEqualTo: loginOrEmail)
                ])
            ).getDocuments { snapshot, _ in
                guard let data = snapshot?.documents.first?.data() else {
                    completion(nil)
                    return
                }

         
                    let usuario = Usuario(nombreUsuario: data["nombreUsuario"] as? String ?? "",
                    email: data["email"] as? String ?? "",
                    contrasenaHash: data["contrasenaHash"] as? String ?? "",
                    fechaCreacion: (data["fechaCreacion"] as? Timestamp)?.dateValue() ?? Date(),
                    estadoUsuario: data["estadoUsuario"] as? Bool ?? true
                )
                completion(usuario)
            }
    }

    // Obtener todos los usuarios (GET ALL)
    func obtenerTodos(completion: @escaping ([Usuario]) -> Void) {
        db.collection("usuarios").getDocuments { snapshot, _ in
            guard let documents = snapshot?.documents else {
                completion([])
                return
            }
            let usuarios = documents.map { d -> Usuario in
                let data = d.data()
                return Usuario(
                    nombreUsuario: data["nombreUsuario"] as? String ?? "",
                    email: data["email"] as? String ?? "",
                    contrasenaHash: data["contrasenaHash"] as? String ?? "",
                    fechaCreacion: (data["fechaCreacion"] as? Timestamp)?.dateValue() ?? Date(),
                    estadoUsuario: data["estadoUsuario"] as? Bool ?? true
                )
            }
            completion(usuarios)
        }
    }

    // Actualizar usuario (opcional)
    func actualizarUsuario(_ usuario: Usuario, completion: @escaping (Error?) -> Void) {
        db.collection("usuarios")
            .whereField("email", isEqualTo: usuario.email)
            .getDocuments { snapshot, _ in
                guard let docID = snapshot?.documents.first?.documentID else {
                    completion(nil)
                    return
                }
                let data: [String: Any] = [
                    "nombreUsuario": usuario.nombreUsuario,
                    "email": usuario.email,
                    "contrasenaHash": usuario.contrasenaHash,
                    "estadoUsuario": usuario.estadoUsuario
                ]
                self.db.collection("usuarios").document(docID).updateData(data, completion: completion)
            }
    }

    // Eliminar usuario (opcional)
    func eliminarUsuario(email: String, completion: @escaping (Error?) -> Void) {
        db.collection("usuarios")
            .whereField("email", isEqualTo: email)
            .getDocuments { snapshot, _ in
                guard let docID = snapshot?.documents.first?.documentID else {
                    completion(nil)
                    return
                }
                self.db.collection("usuarios").document(docID).delete(completion: completion)
            }
    }
}

