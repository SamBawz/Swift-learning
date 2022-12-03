import SwiftUI

struct ContentView: View {
    var body: some View {
        //Parse the LandmarkList view we createtd
        LandmarkList()
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
        //Required to use observable objects
        //This makes the objects available to any subview
            .environmentObject(ModelData())
    }
}
