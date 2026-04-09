import UIKit

class RegisterViewController: UIViewController {

    @IBOutlet weak var txtLogin: UITextField!
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var txtPassword: UITextField!

    private let servicio = ServicioUsuario()

    override func viewDidLoad() {
        super.viewDidLoad()
        
/*Exacto, breve y directo ✅:
@IBAction → método conectado a un control del storyboard; al tocar el botón, entra en acción automáticamente.
UITapGestureRecognizer → reconoce gestos; target es quién recibe el evento (tu view controller), action es qué método ejecutar.
@objc → necesario porque el método se llama mediante selector, que es básicamente una referencia al nombre del método que el runtime de Objective-C puede invocar dinámicamente.
💡 Selector = “apunta a un método para que se ejecute cuando ocurra el evento”.*/

        //registrar fondo guardadndo objeto uiiamgeview
        let alturaExtra: CGFloat = 200
            let fondo2 = UIImageView(frame: CGRect(x: 0, y: 0, width: self.view.bounds.width, height: self.view.bounds.height + alturaExtra))
        fondo2.image = UIImage(named: "registroVet")
        self.view.addSubview(fondo2)
        self.view.sendSubviewToBack(fondo2)
        /*👉 self en Swift es lo mismo que this en Java:
el objeto actual se hace responsable de manejar la UI y sus eventos.
btnBuscar.addActionListener(this);
👉 this = este DlgPersona
👉 Significa: “yo (este diálogo) manejo los eventos del botón”*/
   
    }

    /*UI = User Interface (Interfaz de Usuario)
     Todo lo que empieza con UI en Swift (UIView, UILabel, UIButton, UITableView, etc.) es un objeto que representa algo visual que el usuario ve o con lo que interactúa.*/
    
 
    
    
    @IBAction func btnRegistrarTapped(_ sender: UIButton) {
     

            let login = txtLogin.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
            let email = txtEmail.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
            let password = txtPassword.text ?? ""

            guard !login.isEmpty, !email.isEmpty, !password.isEmpty else {
                mostrarAlerta(titulo: "Error", mensaje: "Todos los campos son obligatorios")
                return
            }

            let vm = UsuarioVM(
                loginUsuario: login,
                email: email,
                contrasena: password
            )

            servicio.registrarUsuario(vm) { result in
                DispatchQueue.main.async {
                    switch result {
                    case .success(let usuario):
                        self.servicio.iniciarSesion(usuario: usuario)
                        self.irPantallaPrincipal()

                    case .failure(let error):
                        if case let ServicioError.mensaje(m) = error {
                            self.mostrarAlerta(titulo: "Error", mensaje: m)
                        }
                    }
                }
            }
        }

    

    private func irPantallaPrincipal() {
       
        /*
        let sb = UIStoryboard(name: "Main", bundle: nil)
        if let vc = sb.instantiateViewController(withIdentifier: "ViewControllerLogin") as? UIViewController {
            navigationController?.pushViewController(vc, animated: true)
        }
         */
    }
    @IBAction func btnVolverTapped(_ sender: UIButton) {
        dismiss(animated: true)
    }

    private func mostrarAlerta(titulo: String, mensaje: String) {
        let alerta = UIAlertController(title: titulo, message: mensaje, preferredStyle: .alert)
        alerta.addAction(UIAlertAction(title: "Aceptar", style: .default))
        present(alerta, animated: true)
    }
}

