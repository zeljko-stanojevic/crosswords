//
//  LabelCollectionViewCell.swift
//  PraksaCrosswords
//
//  Created by Webelinx Praksa 1  on 22/03/2022.
//

import UIKit

class LabelCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var cellContent: UILabel!
    
    override var isSelected: Bool
    {
        didSet
        {
            if isSelected {
                cellContent.font = UIFont.systemFont(ofSize: 22, weight: .bold)
            }
            else {
                cellContent.font = UIFont.systemFont(ofSize: 17, weight: .regular)
            }
        }
    }
    override func awakeFromNib() {
        super.awakeFromNib()
        
        cellContent.font = UIFont.systemFont(ofSize: 17, weight: .regular)
    }
    
//    func getSelected(_ condition: Bool) {
//        if condition {
//            cellContent.font = UIFont.systemFont(ofSize: 22, weight: .bold)
//        }
//        else {
//            cellContent.font = UIFont.systemFont(ofSize: 17, weight: .regular)
//        }
//    }
}
