//
//  UserGameData.swift
//  Slagman
//
//  Created by Greg M. Thompson on 4/6/18.
//  Copyright © 2018 Gregorius T. All rights reserved.
//

import Foundation
import GameKit

class SessionData: NSObject, NSSecureCoding {
  static var supportsSecureCoding: Bool { true }
  static let sharedInstance = SessionData.loadData()
  
  let travels = [
    "The Slag Journeys",
    "The Chronicles of Slagman",
    "Slag Physics",
    "The Slag Recipes"
  ]
  
  let travelChallenges = [
    ["Learn to Slag",
     "Let's Slag",
     "Link The Slag",
     "Power to The Slag",
     "Watch for Slag Mines",
     "Slag Gravity",
     "Are You Feeling Slaggy?",
     "Little Grabby Slags",
     "Mr. Slaggy Says Hello",
     "Time to Slag Up",
     "Bust a Slag Move"],
    ["It's a Good Day to Slag",
     "Slag Hard",
     "Slag Harder",
     "For a Few Slag More",
     "Escape from New Slag",
     "Slag Wars",
     "The Good, The Bad, and The Slag",
     "The Big Slagowski",
     "Pulp Slag",
     "Guardians of The Slag"],
    ["Slag Warp",
     "Transport the Slag",
     "The Slag Principle",
     "The Symmetry of Slag",
     "The Slag Paradox",
     "Slag = MC^Slagged",
     "The Slag Continuum",
     "The Slag Particle",
     "The Quantum Slag",
     "The Theory of Slag"],
    ["Slag Burger",
     "Slag Slaganoff",
     "Mac and Slag",
     "Slag Stew",
     "Slaghetti",
     "Slag and Beans",
     "Prime Slag",
     "Slag Souffle",
     "Fried Slag",
     "Mushy Slags"]
  ]
  
  var gameMode = GameMode.freestyle {
    didSet {
      if gameMode == .slagrun {
        slagrunChallenge = 1
        slagRunPoints = 0
        challengesTotallySlagged = 0
      }
    }
  }
  
  var freestyleChallenge = 0
  var slagrunChallenge = 1
  
  var slagRunPoints = 0 {
    didSet {
      if (gameMode == .slagrun) && (slagRunPoints > bestSlagRun) {
        bestSlagRun = slagRunPoints
      }
    }
  }
  var bestSlagRun = 0
  var challengesTotallySlagged = 0

  override init() {
    super.init()
    print("SessionData init")
  }
  
  required init?(coder aDecoder: NSCoder) {
    print("SessionData init coder")
    
    freestyleChallenge = aDecoder.decodeInteger(forKey: "freestylechallenge")
    bestSlagRun = aDecoder.decodeInteger(forKey: "bestslagrun")
  }
  
  func encode(with aCoder: NSCoder) {
    aCoder.encode(freestyleChallenge, forKey: "freestylechallenge")
    aCoder.encode(bestSlagRun, forKey: "bestslagrun")
  }
  
  class func saveData() {
    print("Saving session data.")
    
    guard let directory = FileManager.default.urls(for: .libraryDirectory, in: .userDomainMask).first else
    {
      assertionFailure("Unable to get file manager library directory.")
      return
    }
    
    let saveURL = directory.appendingPathComponent("SessionData")
    
    do {
      try FileManager.default.createDirectory(atPath: saveURL.path, withIntermediateDirectories: true,
                                              attributes: nil)
    } catch let error as NSError {
      fatalError("Failed to create directory: \(error.debugDescription)")
    }
    
    let fileURL = saveURL.appendingPathComponent("data")
    print("Saving: \(fileURL.path)")
    do {
      let data = try NSKeyedArchiver.archivedData(withRootObject: sharedInstance, requiringSecureCoding: true)
      try data.write(to: fileURL, options: .atomic)
    } catch {
      print("Failed to save session data: \(error.localizedDescription)")
    }
  }
  
  class func loadData() -> SessionData {
    print("Loading session data.")
    
    var sessionData: SessionData?
    
    guard let directory = FileManager.default.urls(for: .libraryDirectory, in: .userDomainMask).first else {
      assertionFailure("Unable to get file manager library directory.")
      return SessionData()
    }
    
    let url = directory.appendingPathComponent("SessionData/data")
    
    if FileManager.default.fileExists(atPath: url.path) {
      do {
        let data = try Data(contentsOf: url)
        sessionData = try NSKeyedUnarchiver.unarchivedObject(ofClass: SessionData.self, from: data)
      } catch {
        print("Failed to decode session data: \(error.localizedDescription)")
      }
    }
    
    if sessionData == nil {
      print("Unable to read session data from library directory.")
      return SessionData()
    }
    
    print("Session data successfully read from library directory.")
    return sessionData!
  }
}
