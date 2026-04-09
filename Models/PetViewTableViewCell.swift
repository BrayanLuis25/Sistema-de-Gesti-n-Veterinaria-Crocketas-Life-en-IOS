//
//  PetViewTableViewCell.swift
//  App.G.I.E.Veterinaria
//
//  Created by DAMII on 21/12/25.
//

import UIKit

class PetViewTableViewCell: UITableViewCell {

    @IBOutlet weak var lblnomMascota: UILabel!
    @IBOutlet weak var lblrazaMascota: UILabel!
    @IBOutlet weak var lbledadMascota: UILabel!
    @IBOutlet weak var lblduenoMascota: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

  
}
