//
//  PantallaBienvenidaPrincipal.swift
//  App.G.I.E.Veterinaria
//
//  Created by DAMII on 7/12/25.
//

import UIKit

class PantallaBienvenidaPrincipal: UIViewController {
    @IBOutlet weak var lblBienvenidaU: UILabel!
    
    @IBOutlet weak var botonSalirLogin: UIButton!
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        let usuario = UserDefaults.standard.string(forKey: "userLogueado") ?? ""
        
        lblBienvenidaU.text = "HOLA:\(usuario)"
        
        //habilitas usuario pueda realizar acciones con este control (imageView)
        botonSalirLogin.isUserInteractionEnabled = true
        let tap = UITapGestureRecognizer(target: self, action: #selector(salir))
        botonSalirLogin.addGestureRecognizer(tap)
    }
    
    @objc func salir() {
        UserDefaults.standard.set(false, forKey: "estarLogueado")
        UserDefaults.standard.removeObject(forKey: "usuarioLogueado")
        
        //REGRESAR A LOGIN DE INICIO
        let storyBoard = UIStoryboard(name: "Main", bundle: nil)
        let viewController = storyBoard.instantiateViewController(withIdentifier: "ViewControllerLogin")
        viewController.modalPresentationStyle = .fullScreen
        present(viewController, animated: true)
    }

    //objeto que representa algo visual
    /*sender es el objeto que disparó el evento, en este caso el botón que el usuario tocó.
     
     Te permite identificar cuál control activó la acción, especialmente útil si varios botones usan la misma función.*/
    @IBAction func btnGestionMascotas(_ sender: UIButton)
    /*Esto conecta el botón del storyboard con tu función.
     
     Swift lo llama automáticamente cuando el usuario toca el botón.*/
    {
       
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let vistaRegistrar = storyboard.instantiateViewController(withIdentifier: "ListaPetViewController")
        vistaRegistrar.modalPresentationStyle = .fullScreen
        present(vistaRegistrar, animated:true)
    }
    /*UIStoryboard es un objeto que representa un storyboard completo, es decir, tu contenedor de escenasr(ui+viewcontorller) vistas.

Main es el storyboard principal que organiza todas las escenas (ViewControllers) de tu app.
Main= Archivocontenedor:Estás diciendo:
“Accede al contenedor principal de escenas”

Dentro de ese storyboard, puedes crear instancias de cualquier vista usando su Storyboard ID:
🔑 Frase clave (guárdala)

UIStoryboard (guiongrafico)-(objeto de la interfazgrafica)es el contenedor de escenas completo(UI+VIEWCONTROLLER); cada escena es 
una vista con
 su ViewController; Main es el contenedor principal de escenas
desde donde instancio vistas por identificador.


🔹 Storyboard

Es la interfaz visual donde colocas la UITableView y las celdas (UITableViewCell).

Cada celda tiene un Identifier que usas en código ("celda").

Puedes usar celdas estándar (solo un textLabel) o celdas personalizadas con varios labels, imágenes, etc.
*/


    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}

/*
 
 
 Parte    Función
 Pais    Modelo con los datos
 PaisCelda    Diseño de cómo se verá cada fila
 ViewController    Controla la pantalla y la tabla
 viewDidLoad()    Crea países y los carga al arreglo
 numberOfRowsInSection    Dice cuántas filas hay
 cellForRowAt    Llena cada fila con datos del arreglo*/



/*
 func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int

 El _ significa que no necesitas usar un nombre externo al llamar al método.
 
 El tableView: UITableView es el objeto de la interfaz que está pidiendo los datos, es decir, tu vista de tabla (UITableView).

 💡 Resumen: _ → no requiere etiqueta externa, tableView → referencia a la tabla de la UI que llama al método.*/
