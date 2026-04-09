//
//  GestionarMascotaViewController.swift
//  App.G.I.E.Veterinaria
//
//  Created by DAMII on 14/12/25.
//

import UIKit

class GestionarMascotaViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func btnHistorialMedico(_ sender: UIButton)
    {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let vistaRegistrar = storyboard.instantiateViewController(withIdentifier: "HistorialMedico")
        vistaRegistrar.modalPresentationStyle = .fullScreen
        present(vistaRegistrar, animated:true)
    }
    
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
