
//
//  Usuario.swift
//  App.G.I.E.Veterinaria
//
//  Created by DAMII on 7/12/25.
//

import Foundation
struct Usuario: Codable{
    var nombreUsuario: String
    var email: String
    var contrasenaHash:String
    var fechaCreacion: Date = Date()
    var estadoUsuario: Bool = true
}
