import SwiftUI

private struct GuideStep: Identifiable {
    let id = UUID()
    let symbol: String
    let title: String
    let detail: String
}

struct SetupGuideView: View {
    private let steps: [GuideStep] = [
        GuideStep(
            symbol: "gearshape",
            title: "Open Settings",
            detail: "Go to Settings → Accessibility → Touch → AssistiveTouch."
        ),
        GuideStep(
            symbol: "power",
            title: "Turn on AssistiveTouch",
            detail: "A floating button now appears on top of every app — this becomes your back button."
        ),
        GuideStep(
            symbol: "hand.tap",
            title: "Open Custom Actions",
            detail: "Scroll down to \"Custom Actions\" and pick a trigger, e.g. Single-Tap or Double-Tap."
        ),
        GuideStep(
            symbol: "plus.circle",
            title: "Create a new gesture",
            detail: "Tap \"Create New Gesture…\" to open the gesture recorder."
        ),
        GuideStep(
            symbol: "hand.draw",
            title: "Record the back swipe",
            detail: "Starting from the very left edge of the screen, swipe right, then tap Save. Name it \"Back\"."
        ),
        GuideStep(
            symbol: "link",
            title: "Assign it to your trigger",
            detail: "Back on the Custom Actions screen, set your chosen trigger (e.g. Single-Tap) to the \"Back\" gesture you just recorded."
        ),
        GuideStep(
            symbol: "checkmark.seal",
            title: "You're done",
            detail: "Tap the floating AssistiveTouch button in any app — it replays the edge swipe and takes you back, just like Android's gesture."
        )
    ]

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Text("This configures a real, working system-wide back gesture using AssistiveTouch — an accessibility feature built into iOS. It takes about a minute to set up once.")
                        .foregroundStyle(.secondary)
                }

                Section("Steps") {
                    ForEach(Array(steps.enumerated()), id: \.element.id) { index, step in
                        HStack(alignment: .top, spacing: 14) {
                            ZStack {
                                Circle()
                                    .fill(Color.blue.opacity(0.15))
                                    .frame(width: 36, height: 36)
                                Text("\(index + 1)")
                                    .font(.subheadline.bold())
                                    .foregroundStyle(.blue)
                            }

                            VStack(alignment: .leading, spacing: 4) {
                                Label(step.title, systemImage: step.symbol)
                                    .font(.headline)
                                Text(step.detail)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }

                Section {
                    Button {
                        if let url = URL(string: UIApplication.openSettingsURLString) {
                            UIApplication.shared.open(url)
                        }
                    } label: {
                        Label("Open Settings", systemImage: "arrow.up.forward.app")
                    }
                } footer: {
                    Text("iOS only lets apps deep-link to their own Settings page, not directly to Accessibility — from there, navigate to Accessibility → Touch → AssistiveTouch.")
                }

                Section("Good to know") {
                    Text("This gesture works in any app that uses the standard iOS \"swipe from edge to go back\" navigation — most apps do. Full-screen apps like games or custom-drawn UIs (some camera or media apps) may not respond to it, since they don't implement that system gesture.")
                        .foregroundStyle(.secondary)
                        .font(.footnote)
                }
            }
            .navigationTitle("Setup Guide")
        }
    }
}
