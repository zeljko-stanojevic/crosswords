//
//  LevelCreator.swift
//  PraksaCrosswords
//
//  Created by Webelinx Praksa 1  on 22/03/2022.
//

struct Level {
    var words = [String]()
    var letters = [String]()
}

enum Directions: Int, CaseIterable {
    case UpToDown = 0
    case DownToUp
    case UpperLeftToLowerRight
    case LowerRightToUpperLeft
    case UpperRightToLowerLeft
    case LowerLeftToUpperRight
    case LeftToRight
    case RightToLeft
}

struct PointInTable {
    var x: Int
    var y: Int
}

import Foundation

class LevelCreator {
    let dimX = 5
    let dimY = 7
    var level = Level()
    let letters = ["A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"]
    var sevenLetterWords: [String] = []
    var sixLetterWords: [String] = []
    var fiveLetterWords: [String] = []
    var fourLetterWords: [String] = []
    
    static var instance: LevelCreator =
    {
        return  LevelCreator()
    }()
    
    init() {
        loadWords()
    }
    
    
    func generateLevel() -> Level {
        level = Level()
        generateLettersMatrix()
        return level
    }
    
    private func generateLettersMatrix() {
        var wordsCount = 0
        var letterCount = 27
        var neededLetters = [Int:String]()
        level.letters = Array(repeating: "", count: 35) as [String]
        var currentWord: String
        repeat {
            var upperBound = 7
            if letterCount > 20 {
                upperBound = 7
            }
            else {
                upperBound = 5
            }
            switch Int.random(in: 4...upperBound) {
            case 7:
                currentWord = self.sevenLetterWords[Int.random(in: self.sevenLetterWords.indices)].uppercased()
            case 6:
                currentWord = self.sixLetterWords[Int.random(in: self.sixLetterWords.indices)].uppercased()
            case 5:
                currentWord = self.fiveLetterWords[Int.random(in: self.fiveLetterWords.indices)].uppercased()
            
            case 4:
                currentWord = self.fourLetterWords[Int.random(in: self.fourLetterWords.indices)].uppercased()
            default:
                currentWord = self.fourLetterWords[Int.random(in: self.fourLetterWords.indices)].uppercased()
            }
            letterCount -= currentWord.count
            let direction = Directions.allCases[Int.random(in: 0..<(Directions.allCases.count - (currentWord.count > 5 ? 6:0)))]
            var x:Int
            var y:Int
            switch direction {
            case .DownToUp:
                x = Int.random(in: 0..<dimX)
                y = Int.random(in: (dimY-(dimY - currentWord.count)-1)..<dimY)
            case .UpToDown:
                x = Int.random(in: 0..<dimX)
                y = Int.random(in: 0..<(dimY - currentWord.count + 1))
                print(x, y)
            case .LeftToRight:
                x = Int.random(in: 0...(dimX - currentWord.count))
                y = Int.random(in: 0..<dimY)
                print(x, y)
            case .RightToLeft:
                x = Int.random(in: (dimX - (dimX - currentWord.count) - 1)..<dimX)
                y = Int.random(in: 0..<dimY)
                print(x, y)
            case .LowerRightToUpperLeft:
                x = Int.random(in: (dimX - (dimX - currentWord.count) - 1)..<dimX)
                y = Int.random(in: (dimY - (dimY - currentWord.count) - 1)..<dimY)
            case .UpperLeftToLowerRight:
                x = Int.random(in: 0...(dimX - currentWord.count))
                y = Int.random(in: 0...(dimY - currentWord.count))
            case .LowerLeftToUpperRight:
                x = Int.random(in: 0...(dimX - currentWord.count))
                y = Int.random(in: (dimY - (dimY - currentWord.count) - 1)..<dimY)
            case .UpperRightToLowerLeft:
                x = Int.random(in: (dimX - (dimX - currentWord.count) - 1)..<dimX)
                y = Int.random(in: 0...(dimY - currentWord.count))
            }
            
            //test loop to see if i have space to write word
            var j = 0
            var index = currentWord.startIndex
            var testX = x
            var testY = y
            while (j < currentWord.count) {
                if level.letters[testY * dimX + testX] == "" || level.letters[testY * dimX + testX] == String(currentWord[index]) {
                    switch direction {
                    case .DownToUp:
                        testY -= 1
                    case .UpToDown:
                        testY += 1
                    case .LeftToRight:
                        testX += 1
                    case .RightToLeft:
                        testX -= 1
                    case .LowerRightToUpperLeft:
                        testY -= 1
                        testX -= 1
                    case .UpperLeftToLowerRight:
                        testY += 1
                        testX += 1
                    case .LowerLeftToUpperRight:
                        testX += 1
                        testY -= 1
                    case .UpperRightToLowerLeft:
                        testY += 1
                        testX -= 1
                    }
                }
                else {
                    print("Ovde je element ", level.letters[testY * dimX + testX])
                    print("A u mojoj reci je ", String(currentWord[index]))
                    neededLetters[j] = String(currentWord[index])
                }
                index = currentWord.index(after: index)
                j += 1
            }
            if (neededLetters.isEmpty) {
                var counter = 0
                index = currentWord.startIndex
                while (counter < currentWord.count) {
                    level.letters[y * dimX + x] = String(currentWord[index])
                    index = currentWord.index(after: index)
                    counter += 1
                    switch direction {
                    case .DownToUp:
                        y -= 1
                    case .UpToDown:
                        y += 1
                    case .LeftToRight:
                        x += 1
                    case .RightToLeft:
                        x -= 1
                    case .LowerRightToUpperLeft:
                        y -= 1
                        x -= 1
                    case .UpperLeftToLowerRight:
                        y += 1
                        x += 1
                    case .LowerLeftToUpperRight:
                        x += 1
                        y -= 1
                    case .UpperRightToLowerLeft:
                        y += 1
                        x -= 1
                    }
                }
            }
            else {
                //get 4..<currentWord.count word that matches the dictionary, reset the dictionary, and then try to write again, if you cant do it then generate again
                if neededLetters.count > 5 {
                    neededLetters.removeAll()
                    continue
                }
                else {
                    currentWord = getWordThatMatches(dictionary: neededLetters, count: currentWord.count)
                    if currentWord == "" {
                        neededLetters.removeAll()
                        continue
                    }
                    else {
                        var counter = 0
                        index = currentWord.startIndex
                        while (counter < currentWord.count) {
                            level.letters[y * dimX + x] = String(currentWord[index])
                            index = currentWord.index(after: index)
                            counter += 1
                            switch direction {
                            case .DownToUp:
                                y -= 1
                            case .UpToDown:
                                y += 1
                            case .LeftToRight:
                                x += 1
                            case .RightToLeft:
                                x -= 1
                            case .LowerRightToUpperLeft:
                                y -= 1
                                x -= 1
                            case .UpperLeftToLowerRight:
                                y += 1
                                x += 1
                            case .LowerLeftToUpperRight:
                                x += 1
                                y -= 1
                            case .UpperRightToLowerLeft:
                                y += 1
                                x -= 1
                            }
                        }
                    }
                }
                neededLetters.removeAll()
                
            }
            wordsCount += 1
            level.words.append(currentWord)
            neededLetters.removeAll()
        } while wordsCount < 6
        
        for index in level.letters.indices {
            if level.letters[index] == "" {
                level.letters[index] = letters[Int.random(in: letters.indices)]
            }
        }
    }
    
    private func getWordThatMatches(dictionary: [Int:String], count: Int) -> String
    {
        var collection: [String]
        switch count {
        case 7:
            collection = self.sevenLetterWords
        case 6:
            collection = self.sixLetterWords
        case 5:
            collection = self.fiveLetterWords
        case 4:
            collection = self.fourLetterWords
        default:
            collection = self.fourLetterWords
        }
        var match = 0
        for item in collection {
            for index in dictionary.keys {
                if dictionary[index] == String(item[item.index(item.startIndex, offsetBy: index)]) {
                    match += 1
                }
            }
            if match == dictionary.count {
                return item
            }
        }
        return ""
    }
    
    private func loadWords() {
        if let url = Bundle.main.url(forResource: "words", withExtension: "json") {
            do {
                let data = try Data(contentsOf: url)
                let decoder = JSONDecoder()
                let jsonData = try decoder.decode([String].self, from: data)
                for item in jsonData {
                    switch item.count {
                    case 7:
                        sevenLetterWords.append(item)
                    case 6:
                        sixLetterWords.append(item)
                    case 5:
                        fiveLetterWords.append(item)
                    case 4:
                        fourLetterWords.append(item)
                    default:
                        print("There is no place for you here!")
                        
                    }
                }
            } catch {
                print("error:\(error)")
            }
        }
    }
}
