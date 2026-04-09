//
//  PetViewController.swift
//  App.G.I.E.Veterinaria
//
//  Created by DAMII on 14/12/25.
//

import UIKit
import FirebaseFirestore

class PetViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    
    @IBOutlet weak var nombreMascota: UITextField!
    @IBOutlet weak var razaMascota: UITextField!
    @IBOutlet weak var edadMascota: UITextField!
    @IBOutlet weak var duenoMascota: UITextField!
    
    //2.PROCESOHACE RUN GET MAASCOTA S TABLEVIEW\
    @IBOutlet weak var mascotasTV: UITableView!
    //3.ARREGLO EN MEMORIA, ALMACENAMIENTO LOCAL si el objeto lo guardas en el arreglo
    var mascotas:[Mascota] = []
    let dbMascotas = Firestore.firestore()

    //4. actualizar
    var mascotasEditar: Mascota?
    
    
        override func viewDidLoad() {
            super.viewDidLoad()
          print("Hola LOG")
            // Do any additional setup after loading the view.
            mascotasTV.dataSource = self
            mascotasTV.delegate = self
          
            obtenerMascotas()
            
            //4.actualizarmascotas
           /*
            if(mascotasEditar != nil)
            {
                nombreMascota.text =
                mascotasEditar?.nomMascota
                razaMascota.text = mascotasEditar?.razaMascota
                edadMascota.text = mascotasEditar?.edadMascota
                duenoMascota.text = mascotasEditar?.duenoMascota
                
            }
            */
            //capturadno para actualizar
            /*
            let nom = nombreMascota.text ?? ""
            let raza = razaMascota.text ?? ""
            let edad = edadMascota.text ?? ""
            let dueno = duenoMascota.text ?? ""
            */
          
                                                 
    }
    
    @IBAction func guardar(_ sender: UIButton){
        
        let nomMascota1 = nombreMascota.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let razaMascota1 = razaMascota.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let edadMascota1 = edadMascota.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let duenoMascota1 = duenoMascota.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        
        let nuevMascota = Mascota(nomMascota: nomMascota1, razaMascota: razaMascota1, edadMascota: edadMascota1, duenoMascota: duenoMascota1)
        /*
         GUARDAN EN ARERGLO
         let nuvMasctv = nuevMascota
         mascotas.append(nuvMasctv)
         mascotasTV.reloadData()
         */
        
        
        if let mascotasEdit = mascotasEditar {
            
            let mascotaActualizada = Mascota(
                id: mascotasEdit.id, // MISMO ID
                nomMascota: nomMascota1,
                razaMascota: razaMascota1,
                edadMascota: edadMascota1,
                duenoMascota: duenoMascota1
            )
            RepositorioMascota.shared.actualizarMascota(mascotaActualizada) { error in
                if error == nil {
                    print("Mascota actualizada")
                    self.obtenerMascotas()
                    self.mascotasEditar = nil
                }
                
                
                
            }
            
            
        }
        else {
            
            
            let nuevaMascota = Mascota(
                // id: mascotasEdit.id, // MISMO ID
                nomMascota: nomMascota1,
                razaMascota: razaMascota1,
                edadMascota: edadMascota1,
                duenoMascota: duenoMascota1
            )
            RepositorioMascota.shared.agregarMascota(nuevMascota) { error in
                if let e = error {
                    print("Error al agregar: \(e.localizedDescription)")
                } else {
                    print("Mascota agregado correctamente")
                    
                    self.obtenerMascotas()   // <- FALTA ESTO
                        }
                    
                }
                
                
                
            }
        
        
        
 }
        
        
    
   
    // TABEL VIEW GET A DOCUMETNO MASCOTAS
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int)->Int{
        
        return mascotas.count //deuvelveme todas las mascotas
    }
     
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell{
        
        let celda = tableView.dequeueReusableCell(withIdentifier: "celdaMascotas") as! PetViewTableViewCell
        let mascotas = mascotas[indexPath.row]
        celda.lblnomMascota.text = mascotas.nomMascota
        celda.lblrazaMascota.text = mascotas.razaMascota
        celda.lbledadMascota.text = mascotas.edadMascota
        celda.lblduenoMascota.text = mascotas.duenoMascota
        return celda
    }
    
    /*Es simplemente una lista vertical de filas, como:

Fila 0 → Celda
Fila 1 → Celda
Fila 2 → Celda

Exacto ✅ lo entendiste bien:

indexPath.row te da el índice del objeto en tu arreglo que corresponde a la fila visual de la tabla.

Luego tomas ese objeto del arreglo: let pais = arregloPaises[indexPath.row].

Finalmente, asignas los valores de ese objeto a la celda para mostrarlo:

celda.lblNombres.text = pais.nombre
celda.lblCapitals.text = pais.capital


🔑 Resumen visual:

Fila 0 (visual) ──> indexPath.row = 0 ──> arregloPaises[0] ──> celda muestra datos
Fila 1 (visual) ──> indexPath.row = 1 ──> arregloPaises[1] ──> celda muestra datos


Cada fila de la tabla no “guarda” el objeto, solo lo representa en pantalla usando la celda. La celda puede ser reutilizada, 
por eso siempre asignas los datos según indexPath.row.*/
    //Crea un constructor inicializador que acepte id opcional
    func obtenerMascotas() {
    dbMascotas.collection("mascotas").getDocuments()
        { snapshot, error in
            if let error = error {
                print("El error es: \(error)")
                return
            }
            self.mascotas.removeAll()
            snapshot?.documents.forEach{
                document in
                let data = document.data()
                let mascotaObten = Mascota(id: document.documentID,
                                           nomMascota:  data["nombre"] as? String ?? "",
                                           razaMascota: data["raza"] as? String ?? "",
                                           edadMascota:  data["edad"] as? String ?? "",
                                           duenoMascota: data["dueno"] as? String ?? "")
                self.mascotas.append(mascotaObten)
            }
            DispatchQueue.main.async {
                self.mascotasTV.reloadData()
            }
        }
    }
     
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */
    @IBAction func btnHistorialMedico(_ sender: UIButton)
    {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let vistaRegistrar = storyboard.instantiateViewController(withIdentifier: "HistorialMedico")
        vistaRegistrar.modalPresentationStyle = .fullScreen
        present(vistaRegistrar, animated:true)
    }
/*1️⃣ numberOfRowsInSection
func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
    return arregloPaises.count
}


Detalle línea por línea:

func tableView(... numberOfRowsInSection section: Int) -> Int

Es un método del protocolo UITableViewDataSource.

La tabla lo llama automáticamente para saber cuántas filas debe dibujar en la sección indicada.

section indica de qué sección se está preguntando el número de filas (generalmente tienes 1 sección, entonces section=0).

-> Int significa que devuelve un entero (el número de filas).

return arregloPaises.count

arregloPaises es tu array de objetos Pais.

.count devuelve la cantidad de elementos que contiene el array.

Es decir, la tabla va a dibujar una fila por cada objeto del array.

🔹 Resumen: La tabla pregunta “¿cuántas filas necesito?” y este método responde con el tamaño del arreglo.

2️⃣ cellForRowAt
func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
    let celda = tableView.dequeueReusableCell(withIdentifier: "celda", for: indexPath) as! PaisCelda
    let pais = arregloPaises[indexPath.row]
    celda.lblnombre.text = pais.nombre
    celda.lblcapital.text = pais.capital
    celda.lblidioma.text = pais.idioma
    celda.imgBandera.image = UIImage(named: pais.bandera)
    return celda
}


Detalle línea por línea:

func tableView(... cellForRowAt indexPath: IndexPath) -> UITableViewCell

También es un método de UITableViewDataSource.

La tabla lo llama para cada fila que debe dibujar, pidiéndote la celda completa.

indexPath contiene:

indexPath.section → la sección (si tienes varias)

indexPath.row → la fila que se está dibujando.

Devuelve un UITableViewCell que la tabla mostrará.

let celda = tableView.dequeueReusableCell(withIdentifier: "celda", for: indexPath) as! PaisCelda

dequeueReusableCell reutiliza una celda que ya existe en memoria (para optimizar, no crear nuevas cada vez).

"celda" es el identificador que pusiste en el storyboard.

as! PaisCelda fuerza el casteo a tu clase personalizada PaisCelda (para poder usar tus outlets).

Resultado: celda ahora apunta a una celda lista para configurar.

let pais = arregloPaises[indexPath.row]

Toma el objeto Pais correspondiente a esta fila.

indexPath.row indica la posición en el array.

celda.lblnombre.text = pais.nombre

Configura el UILabel de la celda con el nombre del país.

celda.lblcapital.text = pais.capital

Configura el UILabel de la capital.

celda.lblidioma.text = pais.idioma

Configura el UILabel del idioma.

celda.imgBandera.image = UIImage(named: pais.bandera)

Crea un UIImage usando el nombre del recurso (pais.bandera).

Asigna la imagen al UIImageView de la celda.

return celda

Devuelve la celda ya configurada a la tabla, que la dibujará en pantalla.*/
}
