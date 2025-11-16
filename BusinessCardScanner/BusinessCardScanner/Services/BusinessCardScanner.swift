//
//  BusinessCardScanner.swift
//  BusinessCardScanner
//
//  OCR service using Vision framework for text recognition
//

import UIKit
import Vision
import VisionKit

class BusinessCardScannerService {

    /// Scans an image and extracts text using Vision framework
    /// - Parameters:
    ///   - image: The UIImage to scan
    ///   - completion: Callback with Result containing either BusinessCard or Error
    func scanImage(_ image: UIImage, completion: @escaping (Result<BusinessCard, Error>) -> Void) {
        guard let cgImage = image.cgImage else {
            completion(.failure(ScanError.invalidImage))
            return
        }

        let requestHandler = VNImageRequestHandler(cgImage: cgImage, options: [:])
        let request = VNRecognizeTextRequest { request, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            self.processTextRecognitionRequest(request, completion: completion)
        }

        // Configure for accurate text recognition
        request.recognitionLevel = .accurate
        request.usesLanguageCorrection = true

        // Perform the text recognition
        DispatchQueue.global(qos: .userInitiated).async {
            do {
                try requestHandler.perform([request])
            } catch {
                completion(.failure(error))
            }
        }
    }

    private func processTextRecognitionRequest(_ request: VNRequest, completion: @escaping (Result<BusinessCard, Error>) -> Void) {
        guard let observations = request.results as? [VNRecognizedTextObservation] else {
            completion(.failure(ScanError.noTextFound))
            return
        }

        // Extract all recognized text
        var recognizedText = ""
        for observation in observations {
            guard let topCandidate = observation.topCandidates(1).first else { continue }
            recognizedText += topCandidate.string + "\n"
        }

        if recognizedText.isEmpty {
            completion(.failure(ScanError.noTextFound))
            return
        }

        // Create BusinessCard from recognized text
        let businessCard = BusinessCard(from: recognizedText)

        DispatchQueue.main.async {
            completion(.success(businessCard))
        }
    }
}

enum ScanError: LocalizedError {
    case invalidImage
    case noTextFound
    case scanningFailed

    var errorDescription: String? {
        switch self {
        case .invalidImage:
            return "The selected image is invalid"
        case .noTextFound:
            return "No text was found in the image"
        case .scanningFailed:
            return "Failed to scan the business card"
        }
    }
}
