//
//  MovieViewModel.swift
//  MDI1-106-Movies
//
//  Created by Jose Eduardo Becerra Flores on 16/12/26.
//

import Foundation
import Combine
import SwiftUI

@Observable
class MovieViewModel: ObservableObject {
    var data:[Movie] = Movie.mockMovies
    
    var isDisplayed: Bool = false
    
    func addMovie(title: String, genre: Genre, year: Int, color: Color){
        data.append(Movie(title: title, genre: genre, year: year, color: color))
    }
    
    func changeStatus(movie: Movie){
        if let index = data.firstIndex(where: { $0.id == movie.id }){
            data[index].isWatched.toggle()
        }
    }
}
