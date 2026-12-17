//
//  IntroductionViewController.swift
//  Slagman
//
//  Created by Greg M. Thompson on 3/21/18.
//  Copyright © 2018 Gregorius T. All rights reserved.
//

import UIKit
import AVFoundation
import GameKit

class IntroductionViewController: UIViewController {
  let gamekitPlayer = GKLocalPlayer.local
  
  @IBOutlet weak var gameCenterButton: UIButton!
  @IBOutlet weak var slagRunButton: UIButton!
  
  override func viewDidLoad() {
    super.viewDidLoad()
    
    // iOS Game Center authentication and sign-in.
    gamekitPlayer.authenticateHandler = { [weak self] (controller, error) in
      DispatchQueue.main.async {
        guard let self = self else { return }
        if let controller = controller {
          self.show(controller, sender: self)
        } else if self.gamekitPlayer.isAuthenticated {
          print("GameKit player successfully authenticated.")
          self.gameCenterButton.isHidden = false
          self.reconcileHighScore()
        } else {
          print("Unable to authenticate GameKit player. GameKit disabled.")
        }
      }
    }
  }
  
  override func viewWillAppear(_ animated: Bool) {
    super.viewWillAppear(animated)
    SessionData.sharedInstance.gameMode = .freestyle
  }
  
  deinit {
    print("Deinit IntroductionViewController")
  }
  
  @IBAction func freeStyleButtonTapped(_ sender: UIButton) {
    performSegue(withIdentifier: "introductiontogame", sender: self)
  }
  
  @IBAction func slagRunButtonTapped(_ sender: UIButton) {
    SessionData.sharedInstance.gameMode = .slagrun
    performSegue(withIdentifier: "introductiontogame", sender: self)
  }
  
  @IBAction func gameCenterButtonTapped(_ sender: UIButton) {
    GKAccessPoint.shared.trigger(leaderboardID: "slagruns", playerScope: .global, timeScope: .allTime) { [weak self] in
      self?.reconcileHighScore()
    }
  }
  
  func reconcileHighScore() {
    GKLeaderboard.loadLeaderboards(IDs: ["slagruns"]) { leaderboards, error in
      guard let leaderboard = leaderboards?.first else { return }
      leaderboard.loadEntries(for: .global, timeScope: .allTime, range: NSRange(location: 1, length: 1)) { localPlayerEntry, _, _, error in
        let gkHighScoreInt = localPlayerEntry?.score ?? 0
        
        if gkHighScoreInt > SessionData.sharedInstance.bestSlagRun {
          print("Session Data best slag run updated with GameKit best score: \(gkHighScoreInt)")
          SessionData.sharedInstance.bestSlagRun = gkHighScoreInt
        } else if SessionData.sharedInstance.bestSlagRun > gkHighScoreInt {
          let bestRun = SessionData.sharedInstance.bestSlagRun
          GKLeaderboard.submitScore(bestRun, context: 0, player: GKLocalPlayer.local, leaderboardIDs: ["slagruns"]) { error in
            if error == nil {
              print("GameKit score updated with Session Data best slag run: \(bestRun)")
            }
          }
        }
      }
    }
  }
  
  @IBAction func unwindToIntroduction(sender: UIStoryboardSegue) {
  }
}
