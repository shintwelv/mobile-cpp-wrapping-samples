import SwiftUI

struct ResizeSheet: View {
    @ObservedObject var viewModel: ImageProcessorViewModel
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Dimensions")) {
                    HStack {
                        Text("Width")
                        Spacer()
                        TextField("Width", text: $viewModel.targetWidth)
                            .keyboardType(.numberPad)
                            .multilineTextAlignment(.trailing)
                    }
                    
                    HStack {
                        Text("Height")
                        Spacer()
                        TextField("Height", text: $viewModel.targetHeight)
                            .keyboardType(.numberPad)
                            .multilineTextAlignment(.trailing)
                    }
                    
                    Toggle("Maintain Aspect Ratio", isOn: $viewModel.maintainAspectRatio)
                }
            }
            .navigationTitle("Resize Image")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Apply") {
                        viewModel.applyResize()
                        dismiss()
                    }
                }
            }
        }
        .presentationDetents([.medium])
    }
}

#Preview {
    ResizeSheet(viewModel: ImageProcessorViewModel())
}
