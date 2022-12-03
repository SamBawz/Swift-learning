import Foundation
import SwiftUI
import CoreLocation

//Structures function as classes
//The codable conformance make it easier to move data between a structure and data file
//The Hasable conformance is used to read data from file
//The Identifiable protocol automaticly uses the id field as the identifier when using a foreach loop
struct Landmark: Hashable, Codable, Identifiable {
    var id: Int
    var name: String
    var park: String
    var state: String
    var description: String
    var isFavorite: Bool
    
    //Properties for the image associated with the landmark
    private var imageName: String
    var image: Image {
        Image(imageName)
    }
    
    private var coordinates: Coordinates
    var locationCoordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(
            latitude: coordinates.latitude,
            longitude: coordinates.longitude)
    }

    struct Coordinates: Hashable, Codable {
        var latitude: Double
        var longitude: Double
    }
}
