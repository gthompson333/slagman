//
//  SlagTravelCell.swift
//  Slagman
//
//  Created by Greg M. Thompson on 5/28/18.
//  Copyright © 2018 Gregorius T. All rights reserved.
//

import UIKit

class SlagTravelCell: UITableViewCell {
  @IBOutlet weak var nameLabel: UILabel!
  
  var travelIndex: Int? {
    didSet {
      guard let travelIndex = travelIndex else { return }
      nameLabel.text = SessionData.sharedInstance.travels[travelIndex]
    }
  }
}
