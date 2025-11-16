//
//  BusinessCard.swift
//  BusinessCardScanner
//
//  Data model for business card information
//

import Foundation

struct BusinessCard: Identifiable {
    let id = UUID()
    var name: String?
    var jobTitle: String?
    var company: String?
    var email: String?
    var phone: String?
    var website: String?
    var address: String?
    var rawText: String

    init(from text: String) {
        self.rawText = text
        self.parseText(text)
    }

    private mutating func parseText(_ text: String) {
        let lines = text.components(separatedBy: .newlines)
            .map { $0.trimmingCharacters(in: .whitespaces) }
            .filter { !$0.isEmpty }

        for line in lines {
            // Email detection
            if let emailMatch = line.firstMatch(of: /[\w\.-]+@[\w\.-]+\.\w+/) {
                self.email = String(emailMatch.output.0)
            }

            // Phone detection (various formats)
            if let phoneMatch = line.firstMatch(of: /[\+]?[(]?[0-9]{1,4}[)]?[-\s\.]?[(]?[0-9]{1,4}[)]?[-\s\.]?[0-9]{1,4}[-\s\.]?[0-9]{1,9}/) {
                let phone = String(phoneMatch.output.0)
                if phone.count >= 7 {
                    self.phone = phone
                }
            }

            // Website detection
            if let websiteMatch = line.firstMatch(of: /(https?:\/\/)?(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&\/\/=]*)/) {
                let website = String(websiteMatch.output.0)
                if !website.contains("@") {
                    self.website = website
                }
            }
        }

        // Simple heuristic: first non-empty line is likely the name
        if let firstName = lines.first, !firstName.contains("@"), !firstName.contains("www") {
            // Check if it doesn't look like a phone number
            if !firstName.contains(where: { "0123456789+()".contains($0) }) || firstName.count < 7 {
                self.name = firstName
            }
        }

        // Try to find job title (often second line)
        if lines.count > 1 {
            let secondLine = lines[1]
            // Check if it looks like a job title (not email, phone, or website)
            if !secondLine.contains("@") &&
               !secondLine.contains("www") &&
               !secondLine.contains(where: { "0123456789+()".contains($0) }) {
                self.jobTitle = secondLine
            }
        }

        // Try to find company (often third line or contains common company suffixes)
        for line in lines {
            if line.contains("Inc.") || line.contains("LLC") ||
               line.contains("Ltd") || line.contains("Corporation") ||
               line.contains("Corp") || line.contains("Co.") {
                self.company = line
                break
            }
        }

        // If no company found using suffixes, try third line
        if self.company == nil && lines.count > 2 {
            let thirdLine = lines[2]
            if !thirdLine.contains("@") &&
               !thirdLine.contains("www") &&
               !thirdLine.contains(where: { "0123456789+()".contains($0) }) {
                self.company = thirdLine
            }
        }

        // Address detection (lines with numbers and common address keywords)
        for line in lines {
            if (line.contains(where: { "0123456789".contains($0) })) &&
               (line.lowercased().contains("street") ||
                line.lowercased().contains("st") ||
                line.lowercased().contains("avenue") ||
                line.lowercased().contains("ave") ||
                line.lowercased().contains("road") ||
                line.lowercased().contains("rd") ||
                line.lowercased().contains("drive") ||
                line.lowercased().contains("suite") ||
                line.lowercased().contains("floor")) {
                self.address = line
                break
            }
        }
    }
}
