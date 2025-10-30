//
//  ResultsViewController.swift
//  NT-Sketcha
//
//  Created by Nhut Tran on 10/25/25.
//

import UIKit

class ResultsViewController: UIViewController {
    @IBOutlet weak var sketchedAnimeImageView: UIImageView!
    @IBOutlet weak var originalAnimeImageView: UIImageView!
    
    var originalAnimeImage: UIImage?
    var sketchedAnimeImage: UIImage?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        originalAnimeImageView.image = originalAnimeImage
        sketchedAnimeImageView.image = sketchedAnimeImage
    }
    

    @IBAction func saveSketchedAnimeImageButtonPressed(_ sender: UIButton) {
        UIImageWriteToSavedPhotosAlbum(sketchedAnimeImage!, nil, nil, nil)
        let alert = UIAlertController(title: "", message: "Your photo has been successfully saved!", preferredStyle: .alert)
        let alertAction = UIAlertAction(title: "OK", style: .default, handler: nil)
        alert.addAction(alertAction)
        present(alert, animated: true)
    }
}
