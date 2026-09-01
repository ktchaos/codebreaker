import SwiftUI

struct Code {
    var kind: Kind
    var pegs: [Peg] = Array(repeating: Code.missingPeg, count: 4)
    
    static let missingPeg: Peg = .clear
    
    enum Kind: Equatable {
        case masterCode(isHidden: Bool)
        case guess
        case attempt([Match])
        case unknown
    }
    
    var matches: [Match]? {
        switch kind {
        case .attempt(let matches): return matches
        default: return nil
        }
    }
    
    var isHidden: Bool {
        switch kind {
        case .masterCode(let isHidden): return isHidden
        default: return false
        }
    }
    
    mutating func randomize(from pegChoices: [Peg]) {
        for index in pegs.indices {
            pegs[index] = pegChoices.randomElement() ?? Code.missingPeg
        }
        print(self)
    }
    
    mutating func reset() {
        pegs = Array(repeating: Code.missingPeg, count: 4)
    }
    
    func match(agains masterCode: Code) -> [Match] {
        let guessCode = self.pegs
        let masterCode = masterCode.pegs

        let exactMatches = guessCode.indices.map { index in
            if masterCode[index] == guessCode[index] {
                return Match.exact
            } else {
                return .noMatch
            }
        }
        
        var remainingPegs: [Peg?] = masterCode.indices.map { index in
            if exactMatches[index] != .exact {
                return masterCode[index]
            }
            return nil
        }
        
        return guessCode.indices.map { index in
            if exactMatches[index] != .exact,
               remainingPegs.contains(guessCode[index]),
               let matchIndex = remainingPegs.firstIndex(of: guessCode[index]) {
                remainingPegs.remove(at: matchIndex)
                return Match.inexact
            } else {
                return exactMatches[index]
            }
        }
    }
}
