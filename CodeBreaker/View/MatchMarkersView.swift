import SwiftUI

struct MatchMarkersView: View {
    // MARK: - Data In
    let matches: [Match]
    
    // MARK: - Body
    var body: some View {
        HStack {
            VStack {
                matchMarker(peg: 0)
                matchMarker(peg: 1)
            }
            VStack {
                matchMarker(peg: 2)
                matchMarker(peg: 3)
            }
        }
    }
    
    func matchMarker(peg: Int) -> some View {
        let exactCount = matches.count { $0 == .exact }
        let foundCount = matches.count { $0 != .noMatch }
        
        return Circle()
            .fill(exactCount > peg ? Color.primary : Color.clear)
            .stroke(foundCount > peg ? Color.primary : Color.clear, lineWidth: 2)
            .aspectRatio(contentMode: .fit)
    }
}

#Preview {
    MatchMarkersView(matches: [.noMatch, .exact, .inexact, .exact])
}
