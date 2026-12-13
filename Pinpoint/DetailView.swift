import SwiftUI

struct DetailView: View {
    let spaceCase: HeadlineCase
    @State private var selectedHotspot: Hotspot?
    @State private var selectedTab = 0 // 0 = Pins & Hype, 1 = Quiet Follow-Up

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text(spaceCase.headline)
                    .font(SpaceTheme.font(size: 24, weight: .bold, relativeTo: .title2))
                    .foregroundStyle(SpaceTheme.creamText)
                    .lineSpacing(3)

                VStack(alignment: .leading, spacing: 6) {
                    Text("HEADLINE & HYPE CHECK")
                        .font(SpaceTheme.font(size: 11, weight: .bold, relativeTo: .caption))
                        .tracking(1.1)
                        .foregroundStyle(SpaceTheme.roseSoft)

                    Text(spaceCase.headlineClaim)
                        .font(SpaceTheme.font(size: 15, weight: .regular, relativeTo: .subheadline))
                        .foregroundStyle(SpaceTheme.creamText.opacity(0.92))
                        .lineSpacing(4)
                }
                .padding(14)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(SpaceTheme.surfaceCard)
                .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .stroke(Color.white.opacity(0.08), lineWidth: 1)
                )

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
                                Circle()
                                    .fill(isSelected ? SpaceTheme.butterSoft : SpaceTheme.mintSoft)
                                    .frame(width: isSelected ? 30 : 24, height: isSelected ? 30 : 24)
                                    .overlay(Circle().stroke(SpaceTheme.inkBackground, lineWidth: 2))
                                    .shadow(color: .black.opacity(0.45), radius: 4)
                            }
                            .position(
                                x: spot.x * geo.size.width,
                                y: spot.y * geo.size.height
                            )
                        }
                    }
                }
                .frame(height: 245)

                Text("Tap a dot on the image to read what that part is in plain language.")
                    .font(SpaceTheme.font(size: 12, weight: .regular, relativeTo: .caption))
                    .foregroundStyle(SpaceTheme.creamText.opacity(0.68))

                Picker("Section", selection: $selectedTab) {
                    Text("Pin Notes").tag(0)
                    Text("Quiet Follow-Up").tag(1)
                }
                .pickerStyle(.segmented)

                if selectedTab == 0 {
                    if let spot = selectedHotspot {
                        VStack(alignment: .leading, spacing: 6) {
                            Text(spot.label)
                                .font(SpaceTheme.font(size: 17, weight: .bold, relativeTo: .headline))
                                .foregroundStyle(SpaceTheme.mintSoft)
                            Text(spot.explanation)
                                .font(SpaceTheme.font(size: 15, weight: .regular, relativeTo: .subheadline))
                                .foregroundStyle(SpaceTheme.creamText.opacity(0.92))
                                .lineSpacing(4)
                        }
                        .padding(14)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(SpaceTheme.surfaceCard)
                        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                    } else {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Select a pin above")
                                .font(SpaceTheme.font(size: 17, weight: .bold, relativeTo: .headline))
                                .foregroundStyle(SpaceTheme.mintSoft)
                            Text("Tap any pin on the image to unpack what you're seeing without needing 10 browser tabs.")
                                .font(SpaceTheme.font(size: 15, weight: .regular, relativeTo: .subheadline))
                                .foregroundStyle(SpaceTheme.creamText.opacity(0.84))
                                .lineSpacing(4)
                        }
                        .padding(14)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(SpaceTheme.surfaceCard)
                        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                    }
                } else {
                    VStack(alignment: .leading, spacing: 12) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("AFTER THE NEWS MOVED ON")
                                .font(SpaceTheme.font(size: 11, weight: .bold, relativeTo: .caption))
                                .tracking(1.1)
                                .foregroundStyle(SpaceTheme.butterSoft)
                            Text(spaceCase.afterHeadlineUpdate)
                                .font(SpaceTheme.font(size: 15, weight: .regular, relativeTo: .subheadline))
                                .foregroundStyle(SpaceTheme.creamText.opacity(0.94))
                                .lineSpacing(4)
                        }

                        ForEach(spaceCase.followUps) { qa in
                            VStack(alignment: .leading, spacing: 4) {
                                Text(qa.question)
                                    .font(SpaceTheme.font(size: 15, weight: .bold, relativeTo: .subheadline))
                                    .foregroundStyle(SpaceTheme.mintSoft)
                                Text(qa.answer)
                                    .font(SpaceTheme.font(size: 14, weight: .regular, relativeTo: .footnote))
                                    .foregroundStyle(SpaceTheme.creamText.opacity(0.88))
                                    .lineSpacing(4)
                            }
                            .padding(12)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(SpaceTheme.surfaceElevated)
                            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                        }
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(SpaceTheme.surfaceCard)
                    .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                }
            }
            .padding()
        }
        .background(SpaceTheme.inkBackground.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
    }
}
