//
//  ReposCell.swift
//  ApiCall
//
//  Created by Droisys Admin on 14/02/26.
//

import UIKit

class ReposCell: UITableViewCell {

    
    @IBOutlet weak var name:UILabel!
    @IBOutlet weak var descriptionLabel:UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configure(with repo: Repository) {
        name.text = repo.name ?? "No Name"
        descriptionLabel.text = repo.description ?? "No Description"
    }

}
