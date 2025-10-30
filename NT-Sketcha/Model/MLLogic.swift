//
//  MLLogic.swift
//  NT-Sketcha
//
//  Created by Nhut Tran on 10/27/25.
//

import CoreML
import Vision
import CoreImage
import UIKit
import CoreVideo
import VideoToolbox

class MLLogic{
    static let shared = MLLogic()
    var sketchedAnimeImage: UIImage?
    
    func transformOriginalImageToSketched(_ image: CIImage){
        //load our model. We wrap our model with VNCoremodel so that Vision can run it
        guard let model = try? VNCoreMLModel(for: anime2sketch().model) else{
            fatalError("Failed to generate the Anime2Sketch ML model.")
        }
        
        //define a request
        let request = VNCoreMLRequest(model: model) { req, err in
            if err != nil{
                fatalError("Error detected")
            }
            
            //our model changes the raw pixels of the CIImage and its output is a pixel buffer image
            guard let results = req.results?.first as? VNPixelBufferObservation else{
                fatalError("Failed to convert image to a buffer observation.")
            }
            let pixelBufferImage = results.pixelBuffer
            
            //we convert the new image (pixel buffer image) to a UIImage so that the users can see it
            let newImage = UIImage(pixelBuffer: pixelBufferImage)!
            self.sketchedAnimeImage = newImage
        }
        
        //provides the image to the request
        let handler = VNImageRequestHandler(ciImage: image)
        do{
            try handler.perform([request])

        } catch{
            print(error)
        }
    }
}

//MARK: - UIImage
extension UIImage {
    public convenience init?(pixelBuffer: CVPixelBuffer) {
        var cgImage: CGImage?
        VTCreateCGImageFromCVPixelBuffer(pixelBuffer, options: nil, imageOut: &cgImage)

        guard let cgImage = cgImage else {
            return nil
        }

        self.init(cgImage: cgImage)
    }
}
