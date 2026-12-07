//
//  CrosswordViewController.swift
//  PraksaCrosswords
//
//  Created by Webelinx Praksa 1  on 22/03/2022.
//

import UIKit

class CrosswordViewController: UIViewController {
    
    var currentLevel:Level!
    let levelCreator = LevelCreator()
    var currentlySelectedWord = ""
    var secondIndexOfIndexPath = -1
    var firstIndexOfIndexPath = -1
    var foundWords = [String]()
    var fingerPath = [IndexPath]()
    var staySelected = [IndexPath]()
    @IBOutlet weak var gestureView: UIView!
    @IBOutlet weak var wordsCollectionView: UICollectionView!
    @IBOutlet weak var lettersCollectionView: UICollectionView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        currentLevel = levelCreator.generateLevel()
        
        wordsCollectionView.delegate = self
        wordsCollectionView.dataSource = self
        wordsCollectionView.allowsMultipleSelection = true
        lettersCollectionView.delegate = self
        lettersCollectionView.dataSource = self
        lettersCollectionView.allowsMultipleSelection = true
        lettersCollectionView.isScrollEnabled = false
        lettersCollectionView.showsVerticalScrollIndicator = false
        lettersCollectionView.showsHorizontalScrollIndicator = false
        lettersCollectionView.isUserInteractionEnabled = false
        let panGesture = UIPanGestureRecognizer(target: self, action: #selector(panGestureRecognized(_:)))
        gestureView.addGestureRecognizer(panGesture)
        
    }
    
    @objc func panGestureRecognized(_ gesture: UIPanGestureRecognizer) {
        let location = gesture.location(in: gestureView)
        if gesture.state == UIPanGestureRecognizer.State.ended {
            
            if currentLevel.words.contains(currentlySelectedWord) {
                let i = currentLevel.words.firstIndex(of: currentlySelectedWord)!
                wordsCollectionView.selectItem(at: IndexPath(item: i, section: 0), animated: true, scrollPosition: .centeredHorizontally)
                staySelected.append(contentsOf: fingerPath)
                checkEndOfGame(word: currentlySelectedWord)
            }
            else {
                for indexPath in fingerPath {
                    if !staySelected.contains(indexPath) {
                        lettersCollectionView.deselectItem(at: indexPath, animated: true)
                    }
                    
                }
            }
                
            currentlySelectedWord = ""
            fingerPath = []
            
        } else {
        let indexPath = lettersCollectionView.indexPathForItem(at: location)
        if let index = indexPath {
            if index == fingerPath.last {return}
            let cell = lettersCollectionView.cellForItem(at: index) as! LabelCollectionViewCell
            if fingerPath.count < 2 {
                fingerPath.append(index)
                currentlySelectedWord.append(cell.cellContent.text ?? "")
                lettersCollectionView.selectItem(at: index, animated: true, scrollPosition: .centeredHorizontally)
            } else if fingerPath[fingerPath.count - 1].item - fingerPath[fingerPath.count - 2].item == index.item - fingerPath[fingerPath.count - 1].item && fingerPath.last != index {
                fingerPath.append(index)
                lettersCollectionView.selectItem(at: index, animated: true, scrollPosition: .centeredHorizontally)
                currentlySelectedWord.append(cell.cellContent.text ?? "")
                
            }
            print(cell.cellContent.text ?? "")
        }
        }
    }
    
    func checkEndOfGame(word: String) {
        foundWords.append(word)
        if foundWords.count >= currentLevel.words.count {
            
            foundWords = []
            staySelected = []
            
            UIView.animate(withDuration: 1, animations: {
                self.lettersCollectionView.alpha = 0.02
                self.wordsCollectionView.alpha = 0.02
            }, completion: {(finished:Bool) in
                self.currentLevel = self.levelCreator.generateLevel()
                self.wordsCollectionView.reloadData()
                self.lettersCollectionView.reloadData()
                UIView.animate(withDuration:1, animations: {
                    self.lettersCollectionView.alpha = 1
                    self.wordsCollectionView.alpha = 1
                })
            })
        }
    }
    
//    func processGestureOnCell(location: CGPoint) {
//        let indexPath = lettersCollectionView.indexPathForItem(at: location)
//        if let index = indexPath {
//            let cell = lettersCollectionView.cellForItem(at: index) as! LabelCollectionViewCell
//            cell.getSelected(true)
//        }
//    }

}

extension CrosswordViewController: UICollectionViewDelegateFlowLayout, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == wordsCollectionView {
            return currentLevel.words.count
        }
        else {
            return currentLevel.letters.count
        }
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "LabelCollectionViewCell", for: indexPath) as! LabelCollectionViewCell
        if collectionView == wordsCollectionView {
            cell.cellContent.text = currentLevel.words[indexPath.item]
            //cell.getSelected(false)
            return cell
        }
        else {
            cell.cellContent.text = currentLevel.letters[indexPath.item]
            //cell.getSelected(false)
            return cell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if collectionView == wordsCollectionView {
            let width = currentLevel.words[indexPath.item].size(withAttributes: [.font: UIFont.systemFont(ofSize: 22, weight: .bold)])
            return CGSize(width: width.width < collectionView.frame.width * 0.3 ? collectionView.frame.width * 0.26:width.width, height: collectionView.frame.height * 0.45)
            
        }
        else {
            return CGSize(width: collectionView.frame.width / 6.5, height: collectionView.frame.width / 6.5)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat
    {
        return collectionView.frame.height / 30
    }
        
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat
    {
        return collectionView.frame.width / 20
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        print("selected item ", indexPath.item)
    }
}
