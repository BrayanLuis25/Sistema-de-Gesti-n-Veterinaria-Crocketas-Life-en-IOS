//
//  LoginVM.swift
//  App.G.I.E.Veterinaria
//
//  Created by DAMII on 7/12/25.
//
import Foundation
struct LoginVM {
    
    let loginOrEmail: String
    let contrasena: String
 
    // Regla 1: campos obligatorios
        var camposCompletos: Bool {
            !loginOrEmail.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
            !contrasena.isEmpty
        }

        // Regla 2: longitud mínima de contraseña
        var contrasenaValida: Bool {
            contrasena.count >= 6
            // txtContrasena.isSecureTextEntry = true
         
        }

        // Regla general
        var esValido: Bool {
            camposCompletos && contrasenaValida
        }

        // Mensaje de error centralizado
        var mensajeError: String {
            if !camposCompletos {
                return "Todos los campos son obligatorios"
            }
            if !contrasenaValida {
                return "La contraseña debe tener al menos 6 caracteres"
            }
            return ""
        }
        
    
}
