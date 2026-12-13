import SwiftUI

import SwiftUI

struct ContentView: View {
    let cases = CaseLoader.load()
    let columns = [GridItem(.flexible(), spacing: 14), GridItem(.flexible(), spacing: 14)]

    private let bgDeep = Color(red: 0.07, green: 0.05, blue: 0.14)
    private let cardSoft = Color(red: 0.13, green: 0.10, blue: 0.23)
    private let roseAccent = Color(red: 1.0, green: 0.56, blue: 0.67)

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Space, explained")
                            .font(.system(.largeTitle, design: .rounded, weight: .bold))
                            .foregroundStyle(.white)

                        Text("Tap a picture to see the big headline, why it sounded wild, and the quieter science that came next.")
                            .font(.system(.subheadline, design: .rounded))
                            .foregroundStyle(.white.opacity(0.78))
                            .lineSpacing(3)
                    }

                    LazyVGrid(columns: columns, spacing: 14) {
                        ForEach(cases) { item in
                            NavigationLink(destination: DetailView(spaceCase: item)) {
                                VStack(alignment: .leading, spacing: 8) {
                                    Image(item.imageName)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(height: 125)
                                        .clipped()
                                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))

                                    Text(item.headline)
                                        .font(.system(.footnote, design: .rounded, weight: .bold))
                                        .foregroundStyle(.white)
                                        .lineLimit(2)
                                        .multilineTextAlignment(.leading)

                                    Text("Tap to unpack →")
                                        .font(.system(.caption2, design: .rounded, weight: .semibold))
                                        .foregroundStyle(roseAccent)
                                }
                                .padding(10)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(cardSoft)
                                .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                            }
                        }
                    }
                }
                .padding()
            }
            .background(bgDeep.ignoresSafeArea())
        }
    }
}

#Preview {
    ContentView()
}
