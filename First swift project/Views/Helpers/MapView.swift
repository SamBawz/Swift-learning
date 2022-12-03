import SwiftUI
import MapKit

struct MapView: View {
    //Add a parameter to determine the coordinates of the map
    var coordinate: CLLocationCoordinate2D
    
    //A state can be used in multiple views
    @State private var region = MKCoordinateRegion()
    
    var body: some View {
        //Map uses region state. Map will automatically with the region variablee
        Map(coordinateRegion: $region)
        //When the map is displayed this function will be fird
            .onAppear {setRegion(coordinate)}
    }
    
    //Function for updating the map coordinates based on the given parameter
    private func setRegion(_ coordinate: CLLocationCoordinate2D) {
           region = MKCoordinateRegion(
               center: coordinate,
               span: MKCoordinateSpan(latitudeDelta: 0.2, longitudeDelta: 0.2)
           )
       }
}

struct MapView_Previews: PreviewProvider {
    static var previews: some View {
        //Preview uses the coordinates of turtlerock
        MapView(coordinate: CLLocationCoordinate2D(latitude: 34.011_286, longitude: -116.166_868))
    }
}
