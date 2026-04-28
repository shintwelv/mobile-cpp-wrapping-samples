import SwiftUI
import PhotosUI
import Combine

@MainActor
class ImageProcessorViewModel: ObservableObject {
    private let model = ImageProcessorModel()
    
    @Published var originalImage: UIImage?
    @Published var processedImage: UIImage?
    @Published var isProcessing: Bool = false
    @Published var rotationAngle: Double = 0
    @Published var isGrayscale: Bool = false
    
    // Resize dimensions
    @Published var targetWidth: String = ""
    @Published var targetHeight: String = ""
    @Published var maintainAspectRatio: Bool = true
    
    // UI state
    @Published var showImagePicker: Bool = false
    @Published var showResizeSheet: Bool = false
    @Published var showSaveOptions: Bool = false
    @Published var alertMessage: String?
    @Published var showAlert: Bool = false

    var hasImage: Bool {
        processedImage != nil
    }

    func resetImage() {
        processedImage = originalImage
        rotationAngle = 0
        isGrayscale = false
        updateDimensions()
    }

    func rotate() {
        rotationAngle = (rotationAngle + 90).truncatingRemainder(dividingBy: 360)
        // Here we would call the C++ rotate_image in a real implementation
        applyChanges()
    }

    func toggleGrayscale() {
        isGrayscale.toggle()
        // Here we would call the C++ grayscale_image in a real implementation
        applyChanges()
    }

    func applyResize() {
        guard let width = Int32(targetWidth), let height = Int32(targetHeight) else {
            return
        }
        // Here we would call the C++ resize_image in a real implementation
        showResizeSheet = false
        applyChanges()
    }

    private func applyChanges() {
        // Placeholder for C++ integration logic
        // For UI implementation, we'll just simulate or use basic SwiftUI transformations
        // In a real scenario, this would pass the buffer to C++ and get it back
    }

    func updateDimensions() {
        if let image = processedImage {
            targetWidth = "\(Int(image.size.width))"
            targetHeight = "\(Int(image.size.height))"
        }
    }
    
    func saveImage(format: String) {
        // Placeholder for save logic
        alertMessage = "Image saved as \(format)"
        showAlert = true
    }
}
