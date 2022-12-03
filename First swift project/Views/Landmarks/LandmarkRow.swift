import SwiftUI

struct LandmarkRow: View {
    //Import from the Landmark model file we created
    var landmark: Landmark
    
    var body: some View {
        HStack {
            landmark.image
                .resizable()
                .frame(width: 50, height: 50)
            Text(landmark.name)
            
            Spacer()
            
            //Add the star image if the given landmark is favorited
            if landmark.isFavorite {
                Image(systemName: "star.fill")
                    .foregroundColor(.yellow)
            }
        }
    }
}

struct LandmarkRow_Previews: PreviewProvider {
    static var previews: some View {
        //A group can return multiple previews
        Group {
            //The preview will have a parameter for a landmark in the json file. This is because we created the landmark variable in the LandmarkRow struct
            LandmarkRow(landmark: ModelData().landmarks[0])
            LandmarkRow(landmark: ModelData().landmarks[1])
        }
        //Adjust the size to be list sized
            .previewLayout(.fixed(width: 300, height: 70))
    }
}
