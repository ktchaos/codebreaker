import SwiftUI
import Foundation

struct CodeBreakerView: View {
    // MARK: - Data Owned by me (source of truth)
    @State private var game = CodeBreaker(pegChoices: [.blue, .yellow, .red, .green])
    @State private var selection: Int = 0
    
    // MARK: - Body
    
    var body: some View {
        VStack {
            Button("Restart") {
                withAnimation(.restart) {
                    game.restart()
                    selection = 0
                }
            }
            CodeView(code: game.masterCode)
            ScrollView {
                if !game.isOver {
                    CodeView(code: game.guess, selection: $selection, ancillaryView: { guessButton })
                }
                ForEach(game.attempts.indices.reversed(), id: \.self) { index in
                    CodeView(code: game.attempts[index]) {
                        if let matches = game.attempts[index].matches {
                            MatchMarkersView(matches: matches)
                        }
                    }
                }
            }
            
            if !game.isOver {
                PegChooser(choices: game.pegChoices, onChoose: changePegAtSelection)
                    .transition(.offset(x: 0, y: 200))
            }
        }
        .padding()
    }
    
    var guessButton: some View {
        Button(GuessButton.label) {
            withAnimation(.guess) {
                game.attemptGuess()
                selection = 0
            }
        }
        .font(.system(size: GuessButton.maximumFontSize))
        .minimumScaleFactor(GuessButton.scaleFactor)
    }
    
    func changePegAtSelection(to peg: Peg) {
        game.setGuessPeg(peg, at: selection)
        selection = (selection + 1) % game.masterCode.pegs.count
    }
    
    // MARK: - Guess button
    struct GuessButton {
        static let label = "Guess"
        static let minimumFontSize: CGFloat = 8
        static let maximumFontSize: CGFloat = 80
        static let scaleFactor = minimumFontSize / maximumFontSize
    }
}

#Preview {
    CodeBreakerView()
}
