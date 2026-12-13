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
    @State private var selectedQA: FollowUpQA?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(spaceCase.headline)
                    .font(.title3.bold())
                    .foregroundStyle(.white)

                Text(spaceCase.headlineClaim)
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.8))

                // Tap-to-inspect image hotspots
                GeometryReader { geo in
                    ZStack(alignment: .topLeading) {
                        Image(spaceCase.imageName)
                            .resizable()
                            .scaledToFill()
                            .frame(width: geo.size.width, height: geo.size.height)
                            .clipped()
                            .cornerRadius(14)

                        ForEach(spaceCase.hotspots) { spot in
                            Button {
                                selectedHotspot = spot
                            } label: {
                                Circle()
                                    .fill(Color.cyan)
                                    .frame(width: 28, height: 28)
                                    .overlay(Circle().stroke(.white, lineWidth: 2))
                            }
                            .position(
                                x: spot.x * geo.size.width,
                                y: spot.y * geo.size.height
                            )
                        }
                    }
                }
                .frame(height: 240)

                if let spot = selectedHotspot {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(spot.label)
                            .font(.headline)
                            .foregroundStyle(.cyan)
                        Text(spot.explanation)
                            .font(.subheadline)
                            .foregroundStyle(.white)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(red: 0.12, green: 0.15, blue: 0.26))
                    .cornerRadius(14)
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text("What Happened After the Headlines")
                        .font(.headline)
                        .foregroundStyle(.yellow)
                    Text(spaceCase.afterHeadlineUpdate)
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.92))
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(red: 0.11, green: 0.13, blue: 0.22))
                .cornerRadius(14)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Quick Follow-Ups")
                        .font(.headline)
                        .foregroundStyle(.white)

                    ForEach(spaceCase.followUps) { qa in
                        Button {
                            selectedQA = qa
                        } label: {
                            Text(qa.question)
                                .font(.subheadline)
                                .foregroundStyle(.white)
                                .padding()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(Color(red: 0.16, green: 0.19, blue: 0.31))
                                .cornerRadius(12)
                        }
                    }

                    if let qa = selectedQA {
                        Text(qa.answer)
                            .font(.subheadline)
                            .foregroundStyle(.white)
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.cyan.opacity(0.18))
                            .cornerRadius(12)
                    }
                }
            }
            .padding()
        }
        .background(Color(red: 0.05, green: 0.06, blue: 0.12).ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
    }
}
