//
//  SeriesList.swift
//  BingeQueuer
//
//  Created by Kief on 05/02/2026.
//

import SwiftUI


struct SeriesList: View {
    @State private var seriesDataList: [Series] = seriesSourceList
   
    
    var body: some View {
        //extension Series: Identifiable {}
        NavigationStack {
            List {
                ForEach(self.seriesDataList) { series in
                    NavigationLink(destination: SeriesDetail(series: series)) {
                        BingeRow(series: series)
                    }
                }
                .onDelete(perform: delete)
                .onMove(perform: move)
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    EditButton()
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        // Add a test series
                        addSeries(title: "Test Series",
                                  description: "This is a test series added by + button.",
                                  seasons: 1,
                                  image: "archer",
                                  latitude: 0.0,
                                  longitude: 0.0)
                        // Refresh local state from the global source
                        seriesDataList = seriesSourceList
                    }) {
                        Image(systemName: "plus")
                    }
                }
            }
        }
    }

    // Enable swipe-to-delete / edit-mode deletes and keep global data in sync
    private func delete(offsets: IndexSet) {
        seriesDataList.remove(atOffsets: offsets)
        seriesSourceList = seriesDataList
    }

    // Support drag-to-reorder and keep global data in sync
    private func move(from source: IndexSet, to destination: Int) {
        seriesDataList.move(fromOffsets: source, toOffset: destination)
        seriesSourceList = seriesDataList
    }
}

struct SeriesList_Previews: PreviewProvider {
    static var previews: some View {
        SeriesList()
    }
}
