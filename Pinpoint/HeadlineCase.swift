//
//  HeadlineCase.swift
//  Pinpoint
//
//  Created by Anvi Dobhal on 12/12/26.
//

import Foundation

struct HeadlineCase: Identifiable, Codable {
    let id: String
    let headline: String
    let imageName: String
    let headlineClaim: String
    let afterHeadlineUpdate: String
    let hotspots: [Hotspot]
    let followUps: [FollowUpQA]
}

struct Hotspot: Identifiable, Codable {
    let id: String
    let label: String
    let x: Double
    let y: Double
    let explanation: String
}

struct FollowUpQA: Identifiable, Codable {
    let id: String
    let question: String
    let answer: String
}

enum CaseLoader {
    static func load() -> [HeadlineCase] {
        guard let url = Bundle.main.url(forResource: "cases", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let decoded = try? JSONDecoder().decode([HeadlineCase].self, from: data) else {
            return []
        }
        return decoded
    }
}
