import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    VStack(alignment: .leading, spacing: 8) {
                        Image(systemName: "arrowshape.turn.up.backward.circle.fill")
                            .font(.system(size: 56))
                            .foregroundStyle(.blue)

                        Text("Back Gesture")
                            .font(.largeTitle.bold())

                        Text("A system-wide back button, iPhone-style.")
                            .font(.title3)
                            .foregroundStyle(.secondary)
                    }

                    calloutCard

                    VStack(alignment: .leading, spacing: 12) {
                        Text("What this app does")
                            .font(.headline)

                        Text("iOS doesn't let any app draw a button or gesture on top of other apps — that's an Android accessibility-service capability, not something Apple exposes. What this app gives you instead is a guided setup for the closest real equivalent built into iOS: a custom AssistiveTouch gesture that replays the system \"swipe from the left edge\" back gesture, triggered from a floating button you can tap in any app.")
                            .foregroundStyle(.secondary)
                    }

                    NavigationLink {
                        SetupGuideView()
                    } label: {
                        HStack {
                            Text("Set up my back gesture")
                                .fontWeight(.semibold)
                            Spacer()
                            Image(systemName: "chevron.right")
                        }
                        .padding()
                        .background(Color.blue)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                }
                .padding()
            }
            .navigationTitle("")
            .navigationBarHidden(true)
        }
    }

    private var calloutCard: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "info.circle.fill")
                .foregroundStyle(.blue)
            Text("This app can't control other apps directly — no app on iOS can. See the About tab for the full explanation of what's possible and why.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding()
        .background(Color.blue.opacity(0.1))
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }
}
