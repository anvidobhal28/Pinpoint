//
//  DetailView.swift
//  Pinpoint
//
//  Created by Anvi Dobhal on 12/12/26.
//

import Foundation
import SwiftUI

struct DetailView: View {
    let spaceCase: HeadlineCase
    @State private var selectedHotspot: Hotspot?
    @State private var selectedTab = 0 // 0 = Hype & Spots, 1 = Quiet Follow-Up

    private let bgDeep = Color(red: 0.07, green: 0.05, blue: 0.14)
    private let cardSoft = Color(red: 0.13, green: 0.10, blue: 0.23)
    private let roseAccent = Color(red: 1.0, green: 0.56, blue: 0.67)
    private let mintAccent = Color(red: 0.45, green: 0.94, blue: 0.87)
    private let goldAccent = Color(red: 1.0, green: 0.82, blue: 0.40)

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(spaceCase.headline)
                    .font(.system(.title2, design: .rounded, weight: .bold))
                    .foregroundStyle(.white)
                    .lineSpacing(3)

                // Clickbait / headline trap pill card
                VStack(alignment: .leading, spacing: 6) {
                    Label("Headline Hype Check", systemImage: "sparkles")
                        .font(.system(.caption, design: .rounded, weight: .bold))
                        .foregroundStyle(roseAccent)

                    Text(spaceCase.headlineClaim)
                        .font(.system(.subheadline, design: .rounded))
                        .foregroundStyle(.white.opacity(0.92))
                        .lineSpacing(4)
                }
                .padding(14)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(cardSoft)
                .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .stroke(roseAccent.opacity(0.35), lineWidth: 1)
                )

                // Image + tappable pins
                GeometryReader { geo in
                    ZStack(alignment: .topLeading) {
                        Image(spaceCase.imageName)
                            .resizable()
                            .scaledToFill()
                            .frame(width: geo.size.width, height: geo.size.height)
                            .clipped()
                            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))

                        ForEach(spaceCase.hotspots) { spot in
                            let isSelected = selectedHotspot?.id == spot.id
                            Button {
                                withAnimation(.spring(response: 0.25)) {
                                    selectedHotspot = spot
                                    selectedTab = 0
                                }
                            } label: {
                                ZStack {
                                    Circle()
                                        .fill(isSelected ? goldAccent : mintAccent)
                                        .frame(width: isSelected ? 32 : 26, height: isSelected ? 32 : 26)
                                        .shadow(color: .black.opacity(0.45), radius: 4)
                                    Circle()
                                        .stroke(.white, lineWidth: 2)
                                        .frame(width: isSelected ? 32 : 26, height: isSelected ? 32 : 26)
                                }
                            }
                            .position(
                                x: spot.x * geo.size.width,
                                y: spot.y * geo.size.height
                            )
                        }
                    }
                }
                .frame(height: 245)

                Text("Tap a glowing dot on the picture for a quick, no-jargon explanation.")
                    .font(.system(.caption, design: .rounded))
                    .foregroundStyle(.white.opacity(0.68))

                Picker("View Mode", selection: $selectedTab) {
                    Text("Pin & Hype").tag(0)
                    Text("Quiet Follow-Up").tag(1)
                }
                .pickerStyle(.segmented)

                if selectedTab == 0 {
                    if let spot = selectedHotspot {
                        VStack(alignment: .leading, spacing: 6) {
                            Text(spot.label)
                                .font(.system(.headline, design: .rounded, weight: .bold))
                                .foregroundStyle(mintAccent)
                            Text(spot.explanation)
                                .font(.system(.subheadline, design: .rounded))
                                .foregroundStyle(.white.opacity(0.95))
                                .lineSpacing(4)
                        }
                        .padding(14)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(cardSoft)
                        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                    } else {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Pick a spot above")
                                .font(.system(.headline, design: .rounded, weight: .bold))
                                .foregroundStyle(mintAccent)
                            Text("Each dot translates a cool visual detail into plain English—no astrophysics degree required.")
                                .font(.system(.subheadline, design: .rounded))
                                .foregroundStyle(.white.opacity(0.85))
                                .lineSpacing(4)
                        }
                        .padding(14)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(cardSoft)
                        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                    }
                } else {
                    VStack(alignment: .leading, spacing: 12) {
                        VStack(alignment: .leading, spacing: 6) {
                            Label("What Happened After the News Moved On", systemImage: "moon.stars")
                                .font(.system(.headline, design: .rounded, weight: .bold))
                                .foregroundStyle(goldAccent)
                            Text(spaceCase.afterHeadlineUpdate)
                                .font(.system(.subheadline, design: .rounded))
                                .foregroundStyle(.white.opacity(0.95))
                                .lineSpacing(4)
                        }

                        ForEach(spaceCase.followUps) { qa in
                            VStack(alignment: .leading, spacing: 4) {
                                Text(qa.question)
                                    .font(.system(.subheadline, design: .rounded, weight: .bold))
                                    .foregroundStyle(mintAccent)
                                Text(qa.answer)
                                    .font(.system(.subheadline, design: .rounded))
                                    .foregroundStyle(.white.opacity(0.88))
                                    .lineSpacing(4)
                            }
                            .padding(12)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.white.opacity(0.05))
                            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                        }
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(cardSoft)
                    .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                }
            }
            .padding()
        }
        .background(bgDeep.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
    }
}
