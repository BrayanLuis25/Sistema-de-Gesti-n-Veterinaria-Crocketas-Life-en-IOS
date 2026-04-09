//
//  MascotaRepository.swift
//  App.G.I.E.Veterinaria
//
//  Created by DAMII on 21/12/25.
//

import Foundation
import FirebaseFirestore

final class RepositorioMascota {
    static let shared = RepositorioMascota()
    private let db = Firestore.firestore()
    private init() {}

    func agregarMascota(_ mascota: Mascota, completion: @escaping (Error?) -> Void) {
        let data: [String: Any] = [
            "nombre": mascota.nomMascota,
            "raza": mascota.razaMascota,
            "edad": mascota.edadMascota,
            "dueno": mascota.duenoMascota,
            "fechaCreacion": Timestamp(date: Date())
        ]
        db.collection("mascotas").addDocument(data: data, completion: completion)
    }
    
    // Actualizar usuario (opcional)
    func actualizarMascota(_ mascotanueva:Mascota, completion: @escaping (Error?) -> Void) {
        db.collection("mascotas")
            .whereField("dueno", isEqualTo: mascotanueva.duenoMascota)
            .getDocuments { snapshot, _ in
                guard let docID = snapshot?.documents.first?.documentID else {
                    completion(nil)
                    return
                }
                let data: [String: Any] = [
                    "nombre": mascotanueva.nomMascota,
                    "raza": mascotanueva.razaMascota,
                    "edad": mascotanueva.edadMascota,
                    "dueno": mascotanueva.duenoMascota,
                    "fechaCreacion": Timestamp(date: Date())
                ]
                self.db.collection("mascotas").document(docID).updateData(data, completion: completion)
            }
    }
}
