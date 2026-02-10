import SwiftUI

/// Landing page matching the React version's dark slate design.
struct ContentView: View {
    @State private var showHatch = false
    @State private var contentOpacity: Double = 0
    @State private var contentOffset: CGFloat = 20
    @State private var eggFloat: CGFloat = 0
    @State private var isHovered = false

    var body: some View {
        if showHatch {
            HatchExperience()
                .transition(.opacity)
        } else {
            landingPage
                .transition(.opacity)
        }
    }

    private var landingPage: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                colors: [
                    Color(red: 0.02, green: 0.04, blue: 0.07),   // slate-950
                    Color(red: 0.06, green: 0.09, blue: 0.16),   // slate-900
                    Color(red: 0.02, green: 0.04, blue: 0.07),   // slate-950
                ],
                startPoint: .top, endPoint: .bottom
            )
            .ignoresSafeArea()

            // Subtle violet glow
            Circle()
                .fill(Color.purple.opacity(0.05))
                .frame(width: 600, height: 600)
                .blur(radius: 120)

            // Content
            VStack(spacing: 32) {
                // Floating egg emoji
                Text("🥚")
                    .font(.system(size: 64))
                    .offset(y: eggFloat)
                    .onAppear {
                        withAnimation(.easeInOut(duration: 3).repeatForever(autoreverses: true)) {
                            eggFloat = -8
                        }
                    }

                VStack(spacing: 12) {
                    Text("Hatch")
                        .font(.system(size: 36, weight: .bold))
                        .foregroundStyle(.white)
                        .tracking(-0.5)

                    Text("Something is waiting to be discovered")
                        .font(.system(size: 18))
                        .foregroundStyle(Color(red: 0.58, green: 0.63, blue: 0.73)) // slate-400
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: 320)
                }

                Button {
                    withAnimation(.easeInOut(duration: 0.5)) {
                        showHatch = true
                    }
                } label: {
                    Text("Get started")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 32)
                        .padding(.vertical, 12)
                        .background(
                            Capsule()
                                .fill(Color(red: 0.49, green: 0.27, blue: 0.85)) // violet-600
                                .shadow(color: Color.purple.opacity(isHovered ? 0.4 : 0.25), radius: 12)
                        )
                }
                .buttonStyle(.plain)
                .scaleEffect(isHovered ? 1.05 : 1.0)
                .onHover { hovering in
                    withAnimation(.easeInOut(duration: 0.15)) {
                        isHovered = hovering
                    }
                }
                .padding(.top, 16)
            }
            .opacity(contentOpacity)
            .offset(y: contentOffset)
            .onAppear {
                withAnimation(.easeOut(duration: 0.8)) {
                    contentOpacity = 1
                    contentOffset = 0
                }
            }
        }
    }
}
