//
//  ViewController.swift
//  LandmarkBook
//
//  Created by Emir Duygulu on 30.05.2026.
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var tableView: UITableView!
    
    var landmarkName = [String]()
    var landmarkImage = [UIImage]()
    var landmarkContent = [String]()
    
    var chosenLandmarkName = String()
    var chosenLandmarkImage: UIImage!
    var chosenLandmarkContent: String!

    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        tableView.delegate = self
        tableView.dataSource = self
        
        
        landmarkName.append("İstanbul")
        landmarkName.append("Madrid")
        landmarkName.append("Paris")
        landmarkName.append("Roma")
        landmarkName.append("London")
        
        landmarkImage.append(UIImage(named: "istanbul.jpg")!)
        landmarkImage.append(UIImage(named: "madrid.png")!)
        landmarkImage.append(UIImage(named: "paris.png")!)
        landmarkImage.append(UIImage(named: "roma.png")!)
        landmarkImage.append(UIImage(named: "london.png")!)
        
        landmarkContent.append("A mesmerizing metropolis that literally bridges Europe and Asia. Istanbul is a vibrant fusion of East and West, where ancient history meets modern culture. From the breathtaking architecture of the Hagia Sophia to the bustling alleys of the Grand Bazaar, it offers a rich, unforgettable sensory journey.")
        
        landmarkContent.append("Spain’s vibrant capital is famous for its lively energy, elegant boulevards, and rich artistic heritage. Home to the world-renowned Prado Museum and the majestic Royal Palace, Madrid perfectly balances cultural depth with an electric nightlife and a legendary culinary scene.")
        
        landmarkContent.append("Known worldwide as the 'City of Light,' Paris is the global epicenter of art, fashion, gastronomy, and romance. Whether you are walking along the Seine, admiring the Eiffel Tower, or exploring world-class museums like the Louvre, the city exudes a timeless elegance.")

        landmarkContent.append("Often called the 'Eternal City,' Rome is essentially a massive, open-air living museum. It is a place where you can walk among ancient wonders like the Colosseum and the Roman Forum, visit the Vatican, and enjoy some of the finest food and architecture in the world.")

        landmarkContent.append("A dynamic global hub where deep-rooted history meets cutting-edge modernity. From iconic landmarks like Big Ben and Buckingham Palace to its diverse, multicultural neighborhoods and world-class theater scene, London is a fast-paced city that has something for everyone.")

        
    }
    
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            return landmarkName.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell()
        
        var content = cell.defaultContentConfiguration()
        content.text = landmarkName[indexPath.row]
        cell.contentConfiguration = content
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        chosenLandmarkName = landmarkName[indexPath.row]
        chosenLandmarkImage = landmarkImage[indexPath.row]
        chosenLandmarkContent = landmarkContent[indexPath.row]
        performSegue(withIdentifier: "toDetailVC", sender: nil)
    }
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "toDetailVC" {
            let destinationVC = segue.destination as! DetailVC
            destinationVC.selectedLandmarkName = chosenLandmarkName
            destinationVC.selectedImage = chosenLandmarkImage
            destinationVC.selectedContent = chosenLandmarkContent
        }
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            self.landmarkName.remove(at: indexPath.row)
            self.landmarkImage.remove(at: indexPath.row)
            self.landmarkContent.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .fade)
        }
    }
}

