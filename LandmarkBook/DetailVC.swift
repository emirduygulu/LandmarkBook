//
//  DetailVC.swift
//  LandmarkBook
//
//  Created by Emir Duygulu on 30.05.2026.
//

import UIKit

class DetailVC: UIViewController {

    @IBOutlet weak var landmarkLabel: UILabel!
    
    @IBOutlet weak var imageView: UIImageView!
    
    @IBOutlet weak var landmarkContent: UILabel!
    
    var selectedLandmarkName = " "
    var selectedImage: UIImage?
    var selectedContent: String = " "
    
    override func viewDidLoad() {
        super.viewDidLoad()

        landmarkLabel.text = selectedLandmarkName
        imageView.image = selectedImage
        landmarkContent.text = selectedContent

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
