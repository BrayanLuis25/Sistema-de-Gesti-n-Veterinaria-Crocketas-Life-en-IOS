//
//  ViewController.swift
//  App.G.I.E.Veterinaria
//
//  Created by DAMII on 7/12/25.
//

import UIKit

class ViewController: UIViewController {
//OULET ESTAR AFUERA(SALIDA) PARA QUE CONECTE ESTE OBJETO CON LA VISTA Y ESTE CODIO(CONECTO QUE NO RETIENE LA VSITA)
    /*Se crea la instancia del ViewController.
     
     Se carga su vista desde el Main.storyboard en memoria.

     Se ejecuta viewDidLoad(), que inicializa arreglos, configura la UI y prepara todo antes de que el usuario vea la vista.*/
    @IBOutlet weak var txtLoginOrEmail: UITextField!
 
    @IBOutlet weak var txtContrasena: UITextField!
    //TRAER EL SERVICIO CLASSS
    private let servicio = ServicioUsuario()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        txtContrasena.isSecureTextEntry = true
        // Do any additional setup after loading the view.
        //cargar el campo bloqueadnoe n ** por seguridad
        //referencia fondoa uiiamgeview
        let alturaExtra: CGFloat = 200
            let fondo = UIImageView(frame: CGRect(x: 0, y: 0, width: self.view.bounds.width, height: self.view.bounds.height + alturaExtra))
        fondo.image = UIImage(named: "loginSab")
        self.view.addSubview(fondo)
        self.view.sendSubviewToBack(fondo)
        
      
        
    
    }
    
    
    @IBAction func btnLoginPressed(_ sender: UIButton){
        
        let login = txtLoginOrEmail.text?
            .trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let contrasena = txtContrasena.text ?? ""

        guard !login.isEmpty, !contrasena.isEmpty else {
            mostrarAlerta(titulo: "Error", mensaje: "Todos los campos son obligatorios")
            return
        }
     
        let vm = LoginVM(
                loginOrEmail: txtLoginOrEmail.text ?? "",
                contrasena: txtContrasena.text ?? ""
            )

            // 👉 VALIDACIÓN DEL FORMULARIO
            guard vm.esValido else {
                mostrarAlerta(titulo: "Error", mensaje: vm.mensajeError)
                return
            }

            // 👉 LÓGICA DE NEGOCIO
            servicio.verificarUsuario(
                loginOrEmail: vm.loginOrEmail,
                contrasena: vm.contrasena
            ) { usuario in

                DispatchQueue.main.async {
                    if let usuarioReal = usuario {
                        self.servicio.iniciarSesion(usuario: usuarioReal)
                        self.IrPantallaBienvenidaPrincipal()
                    } else {
                        self.mostrarAlerta(
                            titulo: "Login fallido",
                            mensaje: "Usuario o contraseña incorrecta"
                        )
                    }
                }
            }
    /*
            //Si el usuario es ocrrecto me voy a la pantallpRINCIAPL
            UserDefaults.standard.set(true, forKey: "estarLogueado")
            UserDefaults.standard.set(login, forKey: "userLogueado")
            IrPantallaBienvenidaPrincipal()*/
        }
    
    @IBAction func btnRegister(_ sender: UIButton)
    {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let vistaRegistrar = storyboard.instantiateViewController(withIdentifier: "RegisterViewController")
        vistaRegistrar.modalPresentationStyle = .fullScreen
        present(vistaRegistrar, animated:true)
    }
    
    func IrPantallaBienvenidaPrincipal() {
        
        let storyBoard = UIStoryboard(name : "Main", bundle: nil)
        let viewController = storyBoard.instantiateViewController(withIdentifier: "IrPantallaBienvenidaPrincipal")
        viewController.modalPresentationStyle = .fullScreen
        present(viewController, animated: true)
        
    }
func mostrarAlerta(titulo: String, mensaje: String ) {
        let alerta = UIAlertController(title: "Alerta Login", message: "Credenciales incorrectas", preferredStyle: .alert)
        alerta.addAction(UIAlertAction(title: "Aceptar", style: .default))
        present(alerta, animated: true)
    }
    
    
}

