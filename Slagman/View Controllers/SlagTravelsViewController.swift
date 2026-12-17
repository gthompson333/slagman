//
//  SlagAdventures.swift
//  Slagman
//
//  Created by Greg M. Thompson on 4/3/18.
//  Copyright © 2018 Gregorius T. All rights reserved.
//

import UIKit

class SlagTravelsViewController: UITableViewController {
  override func viewDidAppear(_ animated: Bool) {
    super.viewDidAppear(animated)
    tableView.reloadData()
  }
  
  deinit {
    print("Deinit SlagTravelsViewController")
  }
  
  override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
    if let destController = segue.destination as? SlagChallengesViewController {
      if let selectedIndexPath = tableView.indexPathForSelectedRow {
        destController.selectedTravelsIndex = selectedIndexPath.row
      }
    }
  }
  
  // MARK: - Table view data source
  override func numberOfSections(in tableView: UITableView) -> Int {
    return 1
  }
  
  override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
    return SessionData.sharedInstance.travels.count
  }
  
  override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
    let cell = tableView.dequeueReusableCell(withIdentifier: "travelcell", for: indexPath) as! SlagTravelCell
    cell.travelIndex = indexPath.row
    
    return cell
  }
}
