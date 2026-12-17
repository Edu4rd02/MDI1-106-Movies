//
//  Movie.swift
//  MDI1-106-Movies
//
//  Created by Jose Eduardo Becerra Flores on 16/12/26.
//

import Foundation
import SwiftUI

struct Movie : Identifiable {
    let id: UUID = UUID()
    let title: String
    let genre: Genre
    let year: Int
    let color: Color
    var isWatched: Bool = false
}

enum Genre : String, CaseIterable, Identifiable {
    case comedy = "Comedy"
    case action = "Action"
    case horror = "Horror"
    
    var id: Self { self }
}


extension Movie {
    static let mockMovies: [Movie] = [
        Movie(title: "Mad Max: Fury Road", genre: .action, year: 2015, color: .orange),
        Movie(title: "John Wick", genre: .action, year: 2014, color: .red),
        Movie(title: "Avengers Doomsday", genre: .action, year: 2026, color: .green),
        Movie(title: "Superbad", genre: .comedy, year: 2007, color: .yellow),
        Movie(title: "The Hangover", genre: .comedy, year: 2009, color: .pink),
        Movie(title: "Get Out", genre: .horror, year: 2017, color: .purple),
        Movie(title: "Hereditary", genre: .horror, year: 2018, color: .blue),
        Movie(title: "The Conjuring", genre: .horror, year: 2013, color: .red)
    ]
}
