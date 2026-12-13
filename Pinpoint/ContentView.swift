import SwiftUI

struct ContentView: View {
    let cases = CaseLoader.load()
    private let columns = [GridItem(.flexible(), spacing: 14), GridItem(.flexible(), spacing: 14)]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("AFTER THE HEADLINES")
                            .font(SpaceTheme.font(size: 11, weight: .bold, relativeTo: .caption))
                            .tracking(1.4)
                            .foregroundStyle(SpaceTheme.roseSoft)

                        Text("Space, Simplified")
                            .font(SpaceTheme.font(size: 30, weight: .bold, relativeTo: .largeTitle))
                            .foregroundStyle(SpaceTheme.creamText)

                        Text("Start with the big headline, spot the hype trap, and read the quiet follow-up in one place.")
                            .font(SpaceTheme.font(size: 15, weight: .regular, relativeTo: .subheadline))
                            .foregroundStyle(SpaceTheme.creamText.opacity(0.75))
                            .lineSpacing(4)
                    }

                    // 1. Top full-width featured card
                    if let first = cases.first {
                        fullWidthCard(for: first, badge: "FEATURED DISSECTION")
                    }

                    // 2. Middle 2-column grid (excludes first and wide last card)
                    let middleCases = cases.count > 2 ? Array(cases.dropFirst().dropLast()) : Array(cases.dropFirst())
                    LazyVGrid(columns: columns, spacing: 14) {
                        ForEach(middleCases) { item in
                            NavigationLink(destination: DetailView(spaceCase: item)) {
                                VStack(alignment: .leading, spacing: 8) {
                                    Image(item.imageName)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(minWidth: 0, maxWidth: .infinity)
                                        .frame(height: 118)
                                        .clipped()
                                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))

                                    Text(item.headline)
                                        .font(SpaceTheme.font(size: 14, weight: .bold, relativeTo: .subheadline))
                                        .foregroundStyle(SpaceTheme.creamText)
                                        .lineLimit(2)
                                        .multilineTextAlignment(.leading)

                                    Text("Tap to unpack →")
                                        .font(SpaceTheme.font(size: 12, weight: .semibold, relativeTo: .caption))
                                        .foregroundStyle(SpaceTheme.mintSoft)
                                }
                                .padding(12)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(SpaceTheme.surfaceCard)
                                .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                                        .stroke(Color.white.opacity(0.08), lineWidth: 1)
                                )
                            }
                        }
                    }

                    // 3. Bottom full-width card for wide side-by-side Solar Flares image
                    if cases.count > 2, let last = cases.last {
                        fullWidthCard(for: last, badge: "WIDE COMPARISON")
                    }
                }
                .padding()
            }
            .background(SpaceTheme.inkBackground.ignoresSafeArea())
        }
    }

    @ViewBuilder
    private func fullWidthCard(for item: HeadlineCase, badge: String) -> some View {
        NavigationLink(destination: DetailView(spaceCase: item)) {
            VStack(alignment: .leading, spacing: 10) {
                Image(item.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))

                Text(badge)
                    .font(SpaceTheme.font(size: 10, weight: .bold, relativeTo: .caption2))
                    .tracking(1.1)
                    .foregroundStyle(SpaceTheme.mintSoft)

                Text(item.headline)
                    .font(SpaceTheme.font(size: 18, weight: .bold, relativeTo: .headline))
                    .foregroundStyle(SpaceTheme.creamText)
                    .multilineTextAlignment(.leading)

                Text("Tap to inspect pins & follow-up →")
                    .font(SpaceTheme.font(size: 13, weight: .semibold, relativeTo: .footnote))
                    .foregroundStyle(SpaceTheme.roseSoft)
            }
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(SpaceTheme.surfaceCard)
            .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .stroke(Color.white.opacity(0.08), lineWidth: 1)
            )
        }
    }
}

#Preview {
    ContentView()
}
