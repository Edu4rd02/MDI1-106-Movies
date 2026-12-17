//
//  MovieCard.swift
//  MDI1-106-Movies
//
//  Created by Jose Eduardo Becerra Flores on 16/12/26.
//

import SwiftUI

struct MovieCard: View {
    
    let movie: Movie
    private let animationDuration : Double = 0.4
    @State private var isFlipped: Bool = false
    var onToggle: () -> Void
    
    var body: some View {
        ZStack{
            // Cara frontal
            VStack(spacing: 15){
                Text(movie.title)
                    .font(.title2.bold())
                    .lineLimit(2)
                    .minimumScaleFactor(0.7)
                Text(movie.genre.rawValue)
                    .font(.title2)
                Text("\(movie.year, format: .number.grouping(.never))")
                    .font(.title3)
                    .foregroundStyle(.secondary)
            }
            .opacity(isFlipped ? 0 : 1)

            VStack(spacing: 15){
                Text(movie.isWatched ? "Movie already watched" : "Movie no watched yet")
                Image(systemName: movie.isWatched ? "checkmark.circle" : "circle")
                    .onTapGesture {
                        onToggle()
                    }
                    .foregroundStyle(movie.isWatched ? .green : .gray)
            }
            .font(.title2)
            .rotation3DEffect(.degrees(180), axis: (x: 0.0, y: 1.0, z: 0.0))
            .opacity(isFlipped ? 1 : 0)
        }
        .multilineTextAlignment(.center)
        .padding()
        .frame(maxWidth: .infinity)
        .frame(height: 160)
        .background(movie.color.opacity(0.4))
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .onTapGesture {
            isFlipped.toggle()
        }
        .rotation3DEffect(.degrees(isFlipped ? 180 : 0), axis: (x: 0.0, y: 1.0, z: 0.0))
        .animation(.easeInOut(duration: animationDuration), value: isFlipped)
    }
}

#Preview {
    MovieCard(
        movie: Movie(title: "Avengers Doomsday", genre: Genre.action, year: 2026, color: .green),
        onToggle: {}
    )
}
