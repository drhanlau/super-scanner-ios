//
//  ResultView.swift
//  BusinessCardScanner
//
//  Display extracted business card information
//

import SwiftUI

struct ResultView: View {
    let businessCard: BusinessCard
    @Environment(\.presentationMode) var presentationMode

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Extracted Information Section
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Extracted Information")
                            .font(.headline)
                            .foregroundColor(.secondary)

                        if let name = businessCard.name {
                            InfoRow(icon: "person.fill", label: "Name", value: name)
                        }

                        if let jobTitle = businessCard.jobTitle {
                            InfoRow(icon: "briefcase.fill", label: "Job Title", value: jobTitle)
                        }

                        if let company = businessCard.company {
                            InfoRow(icon: "building.2.fill", label: "Company", value: company)
                        }

                        if let email = businessCard.email {
                            InfoRow(icon: "envelope.fill", label: "Email", value: email)
                                .onTapGesture {
                                    openEmail(email)
                                }
                        }

                        if let phone = businessCard.phone {
                            InfoRow(icon: "phone.fill", label: "Phone", value: phone)
                                .onTapGesture {
                                    callPhone(phone)
                                }
                        }

                        if let website = businessCard.website {
                            InfoRow(icon: "globe", label: "Website", value: website)
                                .onTapGesture {
                                    openWebsite(website)
                                }
                        }

                        if let address = businessCard.address {
                            InfoRow(icon: "map.fill", label: "Address", value: address)
                        }
                    }
                    .padding()
                    .background(Color(.systemBackground))
                    .cornerRadius(12)
                    .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)

                    // Raw Text Section
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Raw Recognized Text")
                            .font(.headline)
                            .foregroundColor(.secondary)

                        Text(businessCard.rawText)
                            .font(.system(.body, design: .monospaced))
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(.secondarySystemBackground))
                            .cornerRadius(8)
                    }
                    .padding()
                    .background(Color(.systemBackground))
                    .cornerRadius(12)
                    .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
                }
                .padding()
            }
            .navigationTitle("Scan Results")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
            }
        }
    }

    private func openEmail(_ email: String) {
        if let url = URL(string: "mailto:\(email)") {
            UIApplication.shared.open(url)
        }
    }

    private func callPhone(_ phone: String) {
        let cleanPhone = phone.components(separatedBy: CharacterSet.decimalDigits.inverted).joined()
        if let url = URL(string: "tel:\(cleanPhone)") {
            UIApplication.shared.open(url)
        }
    }

    private func openWebsite(_ website: String) {
        var urlString = website
        if !website.hasPrefix("http://") && !website.hasPrefix("https://") {
            urlString = "https://" + website
        }
        if let url = URL(string: urlString) {
            UIApplication.shared.open(url)
        }
    }
}

struct InfoRow: View {
    let icon: String
    let label: String
    let value: String

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .frame(width: 24)

            VStack(alignment: .leading, spacing: 4) {
                Text(label)
                    .font(.caption)
                    .foregroundColor(.secondary)

                Text(value)
                    .font(.body)
            }

            Spacer()
        }
    }
}
