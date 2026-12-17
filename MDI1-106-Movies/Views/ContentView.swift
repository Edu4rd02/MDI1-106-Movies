//
//  ContentView.swift
//  MDI1-106-Movies
//
//  Created by Jose Eduardo Becerra Flores on 16/12/26.
//

import SwiftUI

struct ContentView: View {
    
    private let columns:[GridItem] = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    @State var vm =  MovieViewModel()
    
    var watchedCount: Int {
        vm.data.filter{ $0.isWatched }.count
    }
    
    var body: some View {
        NavigationStack{
            ScrollView{
                VStack(spacing:30){
                    VStack(){
                        HStack{
                            Text("My Watchlist")
                                .font(.title.bold())
                            Spacer()
                            Text("\(vm.data.count) movies")
                        }
                        VStack(alignment: .trailing){
                            ProgressView(value: Double(watchedCount), total: Double(vm.data.count))
                                .animation(.easeInOut, value: watchedCount)
                            Text("\(watchedCount) of \(vm.data.count) watched")
                                .font(.callout)
                                .foregroundStyle(.secondary)
                        }
                    }
                    LazyVGrid(columns: columns) {
                        ForEach(vm.data) { movie in
                            MovieCard(movie: movie, onToggle: {vm.changeStatus(movie: movie)})
                                .transition(
                                    .move(edge: .bottom).combined(with: .opacity)
                                )
                        }
                    }
                }
            }
            .padding()
            .sheet(isPresented: $vm.isDisplayed, content: {
                AddMovieSheet(onAdd: vm.addMovie).presentationDetents([.medium, .large])
            })
            .toolbar{
                ToolbarItem(placement: .topBarTrailing){
                    Button{
                        vm.isDisplayed.toggle()
                    }label:{
                        Image(systemName: "plus")
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
