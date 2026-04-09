//
//  Mascota.swift
//  App.G.I.E.Veterinaria
//
//  Created by DAMII on 21/12/25.
//

import Foundation
struct Mascota {
    let id: String?
    let nomMascota: String
    let razaMascota: String
    let edadMascota: String
    let duenoMascota: String
    
    init(id: String? = nil, nomMascota: String, razaMascota: String, edadMascota: String, duenoMascota: String) {
        self.id = id
        self.nomMascota = nomMascota
        self.razaMascota = razaMascota
        self.edadMascota = edadMascota
        self.duenoMascota = duenoMascota
    }
    
    /* Sí, exactamente (breve):
     
     Tienes un solo constructor, pero con id opcional.

     1.Al registrar (POST a Firebase):
     → creas la mascota sin id (Firebase lo genera).

     2.Al obtener (GET de Firebase):
     → usas el mismo constructor, pero ahora sí pasas el id (documentID).

      No son dos constructores distintos:
     es un constructor flexible que funciona con o sin id según el caso.*/
}
