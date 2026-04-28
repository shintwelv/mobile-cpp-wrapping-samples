import SwiftUI
import PhotosUI

struct MainView: View {
    @StateObject private var viewModel = ImageProcessorViewModel()
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Header
                HStack {
                    Text("Image Processor")
                        .font(.headline)
                        .foregroundStyle(Color.primaryBlue)
                    
                    Spacer()
                    
                    Button("Reset") {
                        viewModel.resetImage()
                    }
                    .disabled(!viewModel.hasImage)
                    .foregroundStyle(viewModel.hasImage ? Color.primaryBlue : Color.gray)
                }
                .padding()
                .background(Color(.systemBackground))
                
                Divider()
                
                // Image View (Center)
                ZStack {
                    Color(.secondarySystemBackground)
                        .edgesIgnoringSafeArea(.all)
                    
                    if let image = viewModel.processedImage {
                        Image(uiImage: image)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .rotationEffect(.degrees(viewModel.rotationAngle))
                            .grayscale(viewModel.isGrayscale ? 1.0 : 0.0)
                            .padding()
                            .transition(.opacity.animation(.easeInOut))
                    } else {
                        VStack(spacing: 12) {
                            Image(systemName: "photo.on.rectangle.angled")
                                .font(.system(size: 60))
                                .foregroundStyle(.secondary)
                            Text("No Image Selected")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                    
                    if viewModel.isProcessing {
                        ProgressView()
                            .scaleEffect(1.5)
                            .padding()
                            .background(.ultraThinMaterial)
                            .cornerRadius(10)
                    }
                }
                
                Divider()
                
                // Action Toolbar (Bottom)
                ActionToolbar(viewModel: viewModel)
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $viewModel.showImagePicker) {
                ImagePicker(image: $viewModel.originalImage, processedImage: $viewModel.processedImage)
            }
            .sheet(isPresented: $viewModel.showResizeSheet) {
                ResizeSheet(viewModel: viewModel)
            }
            .confirmationDialog("Save Image", isPresented: $viewModel.showSaveOptions, titleVisibility: .visible) {
                Button("Save as PNG") { viewModel.saveImage(format: "PNG") }
                Button("Save as JPEG") { viewModel.saveImage(format: "JPEG") }
                Button("Save as BMP") { viewModel.saveImage(format: "BMP") }
                Button("Cancel", role: .cancel) { }
            }
            .alert("Success", isPresented: $viewModel.showAlert) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(viewModel.alertMessage ?? "")
            }
        }
    }
}

struct ActionToolbar: View {
    @ObservedObject var viewModel: ImageProcessorViewModel
    
    var body: some View {
        HStack(spacing: 0) {
            ToolbarButton(icon: "photo.badge.plus", label: "Pick", primary: true) {
                viewModel.showImagePicker = true
            }
            
            ToolbarButton(icon: "rotate.right", label: "Rotate") {
                viewModel.rotate()
            }
            .disabled(!viewModel.hasImage)
            
            ToolbarButton(icon: "circle.lefthalf.filled", label: "Grayscale") {
                viewModel.toggleGrayscale()
            }
            .disabled(!viewModel.hasImage)
            
            ToolbarButton(icon: "arrow.up.left.and.arrow.down.right", label: "Resize") {
                viewModel.updateDimensions()
                viewModel.showResizeSheet = true
            }
            .disabled(!viewModel.hasImage)
            
            ToolbarButton(icon: "square.and.arrow.down", label: "Save", secondary: true) {
                viewModel.showSaveOptions = true
            }
            .disabled(!viewModel.hasImage)
        }
        .padding(.vertical, 8)
        .padding(.horizontal)
        .background(Color(.systemBackground))
    }
}

struct ToolbarButton: View {
    let icon: String
    let label: String
    var primary: Bool = false
    var secondary: Bool = false
    let action: () -> Void
    
    @Environment(\.isEnabled) private var isEnabled
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 20, weight: (primary || secondary) ? .bold : .regular))
                Text(label)
                    .font(.caption2)
            }
            .frame(maxWidth: .infinity)
            .foregroundStyle(secondary ? Color.secondaryPink : (primary ? Color.primaryBlue : (isEnabled ? .primary : .secondary)))
        }
    }
}

#Preview {
    MainView()
}
