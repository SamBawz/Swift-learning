import SwiftUI

struct LandmarkList: View {
    //Variable for storing the observable objects
    @EnvironmentObject var modelData: ModelData
    
    //A state for showing only showing favorite landmarks
    @State private var showFavoritesOnly = false
    
    //An array of favorited landmarks
    var filteredLandmarks: [Landmark] {
        //Filter every landmark in the landmarks array. If showFavoritesOnly is false, do not filter
        modelData.landmarks.filter { landmark in
            (!showFavoritesOnly || landmark.isFavorite)
        }
    }
    
    var body: some View {
        //There are two ways to generate the list
        //Staticly:
        /*
        List {
            //Create a LandmarkRow view with as parameter the count of the value in the json file
            LandmarkRow(landmark: landmarks[0])
            LandmarkRow(landmark: landmarks[1])
        }
         */
        
        //And dynamically:
        //This works like a foreach loop with the id as the identifier, the id can be left out because I use the identifiable protocol in the Landmark class
        /*
        List(landmarks, id: \.id) { landmark in
            LandmarkRow(landmark: landmark)
        }
        */
        
        //Put the final list in a navigationview to generate buttons
        NavigationView {
            List {
                //Toggle button that toggles the showFavoritesOnly state
                Toggle(isOn: $showFavoritesOnly) {
                    Text("Favorites only")
                }
                
                ForEach(filteredLandmarks) { landmark in
                    NavigationLink {
                        //Specify the where the buttons lead
                        //Pass the current landmark to the view
                        LandmarkDetail(landmark: landmark)
                    } label: {
                        LandmarkRow(landmark: landmark)
                    }
                }
            }
            //Give the view a title
            .navigationTitle("Landmarks")
        }
    }
}

struct LandmarkList_Previews: PreviewProvider {
    static var previews: some View {
        LandmarkList()
        //Required to read the observable objects
            .environmentObject(ModelData())

        //Code for previewing your app in all devices
        /*
        ForEach(["iPhone SE (2nd generation)", "iPhone XS Max"], id: \.self) { deviceName in
            LandmarkList()
                .previewDevice(PreviewDevice(rawValue: deviceName))
                .previewDisplayName(deviceName)
                .environmentObject(ModelData())
        }
         */
    }
}
