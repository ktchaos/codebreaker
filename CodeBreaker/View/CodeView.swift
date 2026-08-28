import SwiftUI

struct Selection {
    static let border: CGFloat = 5
    static let cornerRadius: CGFloat = 10
    static let color: Color = .gray(0.85)
    static let shape = RoundedRectangle(cornerRadius: cornerRadius)
}

struct CodeView: View {
        // MARK: - Data In
        let code: Code
    
        // MARK: - Data Shared with Me
        @Binding var selection: Int
        
        // MARK: - Body
        var body: some View {
            HStack {
                ForEach(code.pegs.indices, id: \.self) { index in
                    PegView(peg: code.pegs[index])
                        .padding(Selection.border)
                        .background {
                            if selection == index, code.kind == .guess {
                                Selection.shape
                                    .foregroundColor(Selection.color)
                            }
                        }
                        .overlay {
                            Selection.shape.foregroundStyle(code.isHidden ? Color.gray : .clear)
                        }
                        .onTapGesture {
                            if code.kind == .guess {
                                selection = index
                            }
                        }
                }
                
                Rectangle().foregroundStyle(Color.clear).aspectRatio(1, contentMode: .fit)
                    .overlay {
                        if let matches = code.matches {
                            MatchMarkersView(matches: matches)
                        } else {
                            if code.kind == .guess {
                                guessButton
                            }
                        }
                    }
            }
            
            
        }
    }
