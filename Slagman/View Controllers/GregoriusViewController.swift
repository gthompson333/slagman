//
//  GregoriusViewController.swift
//  Slagman
//
//  Created by Greg M. Thompson on 2/22/18.
//  Copyright © 2018 Gregorius T. All rights reserved.
//

import UIKit

class GregoriusViewController: UIViewController {
  @IBOutlet weak var gregoriusImageView: UIImageView!
  @IBOutlet weak var slagDefinitionLabel: UILabel!
  private var hasTransitioned = false
  private var animator: UIViewPropertyAnimator?
  
  override func viewDidLoad() {
    super.viewDidLoad()
    
    let propertyAnimator = UIViewPropertyAnimator(duration: 2.5, curve: .easeInOut, animations: {
      self.gregoriusImageView?.alpha = 0.0
      self.slagDefinitionLabel?.alpha = 1.0
    })
    
    propertyAnimator.addCompletion { [weak self] finalPosition in
      guard finalPosition == .end else { return }
      DispatchQueue.main.asyncAfter(deadline: .now() + 3.5) { [weak self] in
        self?.transitionToTapStart()
      }
    }
    
    animator = propertyAnimator
    propertyAnimator.startAnimation(afterDelay: 2.0)
  }
  
  @IBAction func exitButtonTapped(_ sender: UIButton) {
    animator?.stopAnimation(true)
    transitionToTapStart()
  }

  private func transitionToTapStart() {
    guard !hasTransitioned else { return }
    hasTransitioned = true
    performSegue(withIdentifier: "gregoriustotapstart", sender: self)
  }
  
  deinit {
    print("Deinit GregoriusViewController")
  }
}
