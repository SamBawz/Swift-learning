//
//  LandmarkDetail.swift
//  First swift project
//
//  Created by Sam Bos on 21/11/2022.
//

import SwiftUI

struct LandmarkDetail: View {
    //Add a landmark parameter when calling this view. This will decide the details to display
    var landmark: Landmark
    
    @EnvironmentObject var modelData: ModelData
    //Find the id of the current landmark
    var landmarkIndex: Int {
        modelData.landmarks.firstIndex(where: { $0.id == landmark.id })!
    }
    
    var body: some View {
        //A scrollview is a group of elements with a scrollbar
        ScrollView {
            //Pass the current landmarks coordinates
            MapView(coordinate: landmark.locationCoordinate)
                //Allows the map to extend to the top of the screen, without a margin
                .ignoresSafeArea(edges: .top)
                .frame(height: 300)
            //Pass the current landmarks image
            CircleImage(image: landmark.image)
                .offset(y: -130)
                .padding(.bottom, -130)
            
            VStack(alignment: .leading)  {
                HStack {
                    //Use the current landmarks name
                    Text(landmark.name)
                        .font(.title)
                    .fontWeight(.bold)
                    //Create the favorite button view with an isSet value based on if the current landmark is favorited
                    FavoriteButton(isSet: $modelData.landmarks[landmarkIndex].isFavorite)
                }
                
                HStack {
                    //Use the current landmarks park
                    Text(landmark.park)
                    Spacer()
                    //Use the current landmarks state
                    Text(landmark.state)
                }
                //Adding these properties to the hstack means every element within will have them
                .font(.subheadline)
                .foregroundColor(.secondary)
                
                Divider()

                Text("About \(landmark.name)")
                    .font(.title2)
                //Use the current landmarks description
                Text(landmark.description)
                
            }
            
            .padding()
        }
        //Adds a title to the scrollview
        .navigationTitle(landmark.name)
                .navigationBarTitleDisplayMode(.inline)
    }
}

struct LandmarkDetail_Previews: PreviewProvider {
    static var previews: some View {
        //The preview will use the first landmark in the array
        LandmarkDetail(landmark: ModelData().landmarks[0])
    }
}
