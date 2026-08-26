import SwiftUI

struct AboutView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Why isn't this automatic?") {
                    Text("Android's universal back gesture is possible because Android lets an app register as an Accessibility Service, which can draw overlays on top of other apps and intercept system-wide gestures. iOS has no equivalent public API — every app runs sandboxed, and none of them, including this one, can draw over or send touches into another app's UI. That's true even for apps distributed outside the App Store, unless the device is jailbroken.")
                        .foregroundStyle(.secondary)
                }

                Section("What actually works") {
                    Label("AssistiveTouch custom gesture — a floating button that replays the system edge-swipe-back gesture in whatever app is frontmost. Built into iOS, no jailbreak needed.", systemImage: "checkmark.circle.fill")
                        .foregroundStyle(.primary)
                    Label("This app's own in-app browser — a real universal back gesture for any website, because it's all inside this app's own sandbox.", systemImage: "checkmark.circle.fill")
                }

                Section("What isn't possible without a jailbreak") {
                    Label("A button or gesture that overlays and controls other apps' navigation directly, the way Android accessibility services can.", systemImage: "xmark.circle")
                        .foregroundStyle(.secondary)
                }

                Section("About") {
                    LabeledContent("App", value: "Back Gesture")
                    LabeledContent("Version", value: "1.0")
                }
            }
            .navigationTitle("About")
        }
    }
}
