import SwiftUI

struct ContentView: View {
    let cases = CaseLoader.load()
    let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("After the Headlines")
                        .font(.largeTitle.bold())
                        .foregroundStyle(.white)

                    Text("Tap a space story to see what confused people in the image and what happened after the news moved on.")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.75))

                    LazyVGrid(columns: columns, spacing: 14) {
                        ForEach(cases) { item in
                            NavigationLink(destination: DetailView(spaceCase: item)) {
                                VStack(alignment: .leading, spacing: 8) {
                                    Image(item.imageName)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(height: 130)
                                        .clipped()
                                        .cornerRadius(12)

                                    Text(item.headline)
                                        .font(.caption.bold())
                                        .foregroundStyle(.white)
                                        .lineLimit(3)
                                        .multilineTextAlignment(.leading)
                                }
                                .padding(10)
                                .background(Color(red: 0.11, green: 0.13, blue: 0.22))
                                .cornerRadius(16)
                            }
                        }
                    }
                }
                .padding()
            }
            .background(Color(red: 0.05, green: 0.06, blue: 0.12).ignoresSafeArea())
        }
    }
}

#Preview {
    ContentView()
}
