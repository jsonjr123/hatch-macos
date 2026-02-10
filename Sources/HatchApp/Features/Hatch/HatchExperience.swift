import SwiftUI

/// Self-contained hatch experience view. Drop into any macOS SwiftUI app.
struct HatchExperience: View {
    @State private var viewModel = HatchViewModel()

    var onComplete: (() -> Void)?

    // Screen shake state
    @State private var shakeOffset: CGSize = .zero

    private var showShake: Bool {
        viewModel.stage == .wobble && viewModel.crackLevel >= 3
    }

    var body: some View {
        ZStack {
            // Background
            MeadowBackground(stage: viewModel.stage)

            // Ambient particles
            Fireflies(visible: viewModel.stage == .idle || viewModel.stage == .wobble)
            Petals(visible: viewModel.stage == .idle || viewModel.stage == .wobble)

            // Center content
            VStack {
                Spacer()

                ZStack {
                    // Burst effects layer
                    if viewModel.stage == .burst {
                        ShellPieces(visible: true)
                        EnergyRing(visible: true)
                        BurstSparkles(visible: true)
                    }

                    // Egg (visible in idle, wobble, crack)
                    if viewModel.stage != .burst && viewModel.stage != .reveal {
                        EggView(
                            stage: viewModel.stage,
                            crackLevel: viewModel.crackLevel,
                            onTap: { viewModel.handleEggTap() }
                        )
                        .transition(.scale.combined(with: .opacity))
                    }

                    // Creature (visible in reveal)
                    if viewModel.stage == .burst || viewModel.stage == .reveal {
                        VStack(spacing: -4) {
                            CreatureView(visible: viewModel.stage == .reveal)

                            if viewModel.stage == .reveal {
                                RevealSparkles(visible: true)
                            }
                        }
                        .transition(.opacity)
                    }
                }

                // Tap text
                if viewModel.stage == .idle {
                    PulsingText(text: "Tap the egg")
                        .padding(.top, 32)
                        .transition(.opacity)
                }

                Spacer()
            }
            .zIndex(10)

            // White flash
            if viewModel.stage == .burst {
                WhiteFlash(visible: true)
                    .zIndex(50)
            }

            // Toast
            if viewModel.showToast {
                VStack {
                    Spacer()
                    ToastView(message: "A new friend has hatched! 🐣")
                        .padding(.bottom, 40)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                }
                .zIndex(100)
            }
        }
        .offset(shakeOffset)
        .onChange(of: showShake) { _, shaking in
            if shaking { startShake() } else { shakeOffset = .zero }
        }
        .onAppear {
            viewModel.onComplete = onComplete
        }
        .animation(.easeInOut(duration: 0.3), value: viewModel.stage)
        .animation(.easeInOut(duration: 0.3), value: viewModel.showToast)
    }

    private func startShake() {
        guard showShake else { return }
        withAnimation(.linear(duration: 0.05)) {
            shakeOffset = CGSize(
                width: CGFloat.random(in: -4...4),
                height: CGFloat.random(in: -3...3)
            )
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) {
            if showShake { startShake() }
        }
    }
}

// MARK: - Pulsing Text

private struct PulsingText: View {
    let text: String
    @State private var opacity: Double = 0.5

    var body: some View {
        Text(text)
            .font(.system(size: 18, weight: .light))
            .tracking(2)
            .foregroundStyle(.white.opacity(0.8))
            .shadow(color: .black.opacity(0.5), radius: 4)
            .opacity(opacity)
            .onAppear {
                withAnimation(.easeInOut(duration: 2).repeatForever(autoreverses: true)) {
                    opacity = 1.0
                }
            }
    }
}

// MARK: - Toast

private struct ToastView: View {
    let message: String

    var body: some View {
        Text(message)
            .font(.system(size: 16, weight: .medium))
            .foregroundStyle(.white)
            .padding(.horizontal, 24)
            .padding(.vertical, 12)
            .background(.ultraThinMaterial, in: Capsule())
            .shadow(radius: 8)
    }
}
