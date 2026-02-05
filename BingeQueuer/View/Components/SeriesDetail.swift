//
//  SeriesDetail.swift
//  BingeQueuer
//
//  Created by Kief on 05/02/2026.
//

import SwiftUI
import MapKit

struct SeriesDetail: View {
    var series: Series
    var spacerSize: CGFloat = 200
    var spacerSize2: CGFloat = 100
    var imageSize: CGFloat = 200
    var mapHeight = 300.0
    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                MapView(coordinate: CLLocationCoordinate2DMake(series.latitude, series.longitude))
                    .frame(height: mapHeight)
                
                CircleImage(image: Image(series.image)
                    .resizable())
                    .offset(y: -spacerSize)
                    .padding(.bottom, -spacerSize)
                    .scaledToFit()
                    .frame(width: imageSize, height: imageSize)
                    .frame(maxWidth: .infinity, alignment: .center)
                VStack(alignment: .leading) {
                    Text(series.title).font(Font.largeTitle.bold())
                    Text("Seasons: " + String(series.seasons)).font(Font.subheadline.italic())
                    Spacer()
                    Spacer()
                    Text("About " + series.title).font(Font.title)
                    Text(series.description)
                }
                .offset(y: -spacerSize2)
            }

        }
        .navigationTitle(series.title)
        .navigationBarTitleDisplayMode(.inline)
        
    }
}

#Preview {
    SeriesDetail(series: seriesSourceList.first!)
}
