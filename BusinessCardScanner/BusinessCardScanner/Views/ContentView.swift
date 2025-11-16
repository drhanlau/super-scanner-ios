//
//  ContentView.swift
//  BusinessCardScanner
//
//  Main view with camera button and scanning functionality
//

import SwiftUI

struct ContentView: View {
    @State private var showCamera = false
    @State private var showPhotoPicker = false
    @State private var selectedImage: UIImage?
    @State private var businessCard: BusinessCard?
    @State private var isScanning = false
    @State private var showResult = false
    @State private var errorMessage: String?
    @State private var showError = false

    private let scanner = BusinessCardScannerService()

    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                // Header
                VStack(spacing: 10) {
                    Image(systemName: "doc.text.viewfinder")
                        .font(.system(size: 80))
                        .foregroundColor(.blue)

                    Text("Business Card Scanner")
                        .font(.title)
                        .fontWeight(.bold)

                    Text("Scan business cards and extract contact information instantly")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                .padding(.top, 60)

                Spacer()

                // Action Buttons
                VStack(spacing: 16) {
                    Button(action: {
                        showCamera = true
                    }) {
                        HStack {
                            Image(systemName: "camera.fill")
                                .font(.title2)
                            Text("Take Photo")
                                .font(.headline)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }

                    Button(action: {
                        showPhotoPicker = true
                    }) {
                        HStack {
                            Image(systemName: "photo.fill")
                                .font(.title2)
                            Text("Choose from Library")
                                .font(.headline)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue.opacity(0.1))
                        .foregroundColor(.blue)
                        .cornerRadius(12)
                    }
                }
                .padding(.horizontal, 30)

                Spacer()

                // Features
                VStack(alignment: .leading, spacing: 12) {
                    FeatureRow(icon: "checkmark.circle.fill", text: "Extract names and job titles")
                    FeatureRow(icon: "checkmark.circle.fill", text: "Detect phone numbers and emails")
                    FeatureRow(icon: "checkmark.circle.fill", text: "Find websites and addresses")
                }
                .padding(.horizontal, 30)
                .padding(.bottom, 40)
            }
            .navigationBarHidden(true)
        }
        .sheet(isPresented: $showCamera) {
            CameraView(selectedImage: $selectedImage)
        }
        .sheet(isPresented: $showPhotoPicker) {
            PhotoPickerView(selectedImage: $selectedImage)
        }
        .sheet(isPresented: $showResult) {
            if let card = businessCard {
                ResultView(businessCard: card)
            }
        }
        .overlay {
            if isScanning {
                ZStack {
                    Color.black.opacity(0.4)
                        .ignoresSafeArea()

                    VStack(spacing: 20) {
                        ProgressView()
                            .scaleEffect(1.5)
                            .tint(.white)

                        Text("Scanning...")
                            .foregroundColor(.white)
                            .font(.headline)
                    }
                    .padding(40)
                    .background(Color(.systemBackground))
                    .cornerRadius(16)
                }
            }
        }
        .alert("Error", isPresented: $showError) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(errorMessage ?? "An unknown error occurred")
        }
        .onChange(of: selectedImage) { newImage in
            if let image = newImage {
                scanImage(image)
            }
        }
    }

    private func scanImage(_ image: UIImage) {
        isScanning = true
        errorMessage = nil

        scanner.scanImage(image) { result in
            isScanning = false

            switch result {
            case .success(let card):
                businessCard = card
                showResult = true
            case .failure(let error):
                errorMessage = error.localizedDescription
                showError = true
            }

            // Reset selected image
            selectedImage = nil
        }
    }
}

struct FeatureRow: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.green)
            Text(text)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
    }
}

#Preview {
    ContentView()
}
