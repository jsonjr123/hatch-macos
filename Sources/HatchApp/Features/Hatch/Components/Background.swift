import SwiftUI

/// Meadow background with warm overlay on reveal.
struct MeadowBackground: View {
    let stage: HatchStage

    private var isReveal: Bool { stage == .reveal }

    var body: some View {
        ZStack {
            // Background image
            if let url = Bundle.main.url(forResource: "background", withExtension: "webp"),
               let nsImage = NSImage(contentsOf: url) {
                Image(nsImage: nsImage)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .ignoresSafeArea()
            } else {
                // Fallback gradient
                LinearGradient(
                    colors: [Color(red: 0.2, green: 0.4, blue: 0.2), Color(red: 0.1, green: 0.3, blue: 0.15)],
                    startPoint: .top, endPoint: .bottom
                )
                .ignoresSafeArea()
            }

            // Warm overlay on reveal
            Color(red: 1.0, green: 0.78, blue: 0.39)
                .opacity(isReveal ? 0.15 : 0)
                .ignoresSafeArea()
                .animation(.easeInOut(duration: 2), value: isReveal)
        }
    }
}
