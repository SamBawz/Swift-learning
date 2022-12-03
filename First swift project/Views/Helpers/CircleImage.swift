import SwiftUI

struct CircleImage: View {
    //Add a parameter to specify which image to display
    var image : Image
    
    var body: some View {
        image
            .clipShape(Circle())
            .overlay {
                Circle().stroke(.white, lineWidth: 4)
            }
        .shadow(radius: 7)
    }
}

struct CircleImage_Previews: PreviewProvider {
    static var previews: some View {
        //Preview uses the turtlerock image from the assets
        CircleImage(image: Image("turtlerock"))
    }
}
