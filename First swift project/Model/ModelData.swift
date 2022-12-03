//This file whill load the json data from the landmarkData.json file while Landmark provides the class to put the data into

import Foundation
//Necessary to use observable objects
import Combine

//ObservableObjects are objects (what the array of landmarks consists of) that automatically update the views in which they are used. If you for example change the name of a landmark, the landmark details page will display the new name automatically.
final class ModelData: ObservableObject {
    //Use the load function the get the objects from the Landmarks.json file
    @Published var landmarks: [Landmark] = load("landmarkData.json")
}

//Function for loading data from the json file
func load<T: Decodable>(_ filename: String) -> T {
    let data: Data

    guard let file = Bundle.main.url(forResource: filename, withExtension: nil)
    else {
        fatalError("Couldn't find \(filename) in main bundle.")
    }

    do {
        data = try Data(contentsOf: file)
    } catch {
        fatalError("Couldn't load \(filename) from main bundle:\n\(error)")
    }

    do {
        let decoder = JSONDecoder()
        return try decoder.decode(T.self, from: data)
    } catch {
        fatalError("Couldn't parse \(filename) as \(T.self):\n\(error)")
    }
}
