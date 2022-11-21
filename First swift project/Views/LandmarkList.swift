import SwiftUI

struct LandmarkList: View {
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
            List(landmarks) { landmark in
                NavigationLink {
                    //Specify the where the buttons lead
                    LandmarkDetail()
                } label: {
                    LandmarkRow(landmark: landmark)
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
    }
}
