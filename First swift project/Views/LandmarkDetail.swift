//
//  LandmarkDetail.swift
//  First swift project
//
//  Created by Sam Bos on 21/11/2022.
//

import SwiftUI

struct LandmarkDetail: View {
    var body: some View {
        VStack {
            MapView()
                //Allows the map to extend to the top of the screen, without a margin
                .ignoresSafeArea(edges: .top)
                .frame(height: 300)
            CircleImage()
                .offset(y: -130)
                .padding(.bottom, -130)
            
            VStack(alignment: .leading)  {
                Text("Turtle rock")
                    .font(.title)
                    .fontWeight(.bold)
                
                HStack {
                    Text("Joshua Tree National Park”")
                    Spacer()
                    Text("California")
                }
                //Adding these properties to the hstack means every element within will have them
                .font(.subheadline)
                .foregroundColor(.secondary)
                
                Divider()

                Text("About Turtle Rock")
                    .font(.title2)
                Text("Descriptive text goes here.")
                
            }
            
            .padding()
            Spacer()
        }
    }
}

struct LandmarkDetail_Previews: PreviewProvider {
    static var previews: some View {
        LandmarkDetail()
    }
}
