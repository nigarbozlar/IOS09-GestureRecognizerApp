//
//  ViewController.swift
//  GestureRecognizerApp
//
//  Created by Nigar Bozbaş on 29.01.2026.
//

import UIKit

class ViewController: UIViewController {

    var isIstanbul = true
    
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var myLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        imageView.isUserInteractionEnabled = true
        let gestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(changePic))
        imageView.addGestureRecognizer(gestureRecognizer)
    }
    @objc func changePic() {
        
        if isIstanbul == true {
            imageView.image = UIImage(named: "izmir")
            myLabel.text = "İzmir"
            isIstanbul = false
        }
        else {
            imageView.image = UIImage(named: "istanbul")
            myLabel.text = "İstanbul"
            isIstanbul = true
        }
        
    }

}

