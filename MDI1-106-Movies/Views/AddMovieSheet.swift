//
//  AddMovieSheet.swift
//  MDI1-106-Movies
//
//  Created by Jose Eduardo Becerra Flores on 16/12/26.
//

import SwiftUI

struct AddMovieSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State private var movieTitle: String = ""
    @State private var movieGenre: Genre = .action
    @State private var movieYear: Int?
    @State private var color: Color = .blue
    private let colors: [Color] = [.red, .orange, .yellow, .green, .blue, .purple, .pink]
    var onAdd: (String, Genre, Int, Color) -> Void
    
    var body: some View {
        NavigationStack{
            VStack{
                TextField("Movie title...", text: $movieTitle)
                    .padding()
                    .background(.gray.opacity(0.15))
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                
                TextField("Movie year...", value: $movieYear, format: .number.grouping(.never))
                    .keyboardType(.numberPad)
                    .padding()
                    .background(.gray.opacity(0.15))
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                
                Picker("Choose a genre...", selection: $movieGenre ){
                    ForEach(Genre.allCases){
                        Text($0.rawValue)
                    }
                }

                
                HStack(spacing: 12) {
                                    ForEach(colors, id: \.self) { option in
                                        Circle()
                                            .fill(option)
                                            .frame(width: 32, height: 32)
                                            .overlay {
                                                if option == color {
                                                    Circle()
                                                        .stroke(.primary, lineWidth: 3)
                                                        .padding(-4)
                                                }
                                            }
                                            .onTapGesture { color = option }
                                    }
                                }
                                .padding(.vertical, 4)
            }.padding()
                .navigationTitle("New movie")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar{
                    ToolbarItem(placement: .topBarLeading){
                        Button{
                            dismiss()
                        }label:{
                            Image(systemName: "xmark")
                        }
                    }
                    
                    ToolbarItem(placement: .topBarTrailing){
                        Button{
                            withAnimation(.easeInOut){
                                guard let year = movieYear else { return }
                                onAdd(movieTitle, movieGenre, year, color)
                                movieTitle = ""
                                dismiss()
                            }
                        }label:{
                            Text("Add")
                        }
                        .disabled(movieTitle.trimmingCharacters(in: .whitespaces).isEmpty || movieYear == nil)
                    }
                }
        }
    }
}

#Preview {
    AddMovieSheet(
        onAdd: { _, _, _ , _ in}
    )
}
