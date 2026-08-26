import SwiftUI
import WebKit

struct BrowserView: View {
    @State private var urlString = "https://www.apple.com"
    @State private var pendingURL: URL? = URL(string: "https://www.apple.com")
    @State private var canGoBack = false
    @State private var canGoForward = false
    @State private var goBackTrigger = 0
    @State private var goForwardTrigger = 0
    @State private var isLoading = false

    var body: some View {
        NavigationStack {
            WebView(
                url: pendingURL,
                goBackTrigger: goBackTrigger,
                goForwardTrigger: goForwardTrigger,
                canGoBack: $canGoBack,
                canGoForward: $canGoForward,
                isLoading: $isLoading
            )
            .overlay(alignment: .top) {
                if isLoading {
                    ProgressView()
                        .padding(.top, 6)
                }
            }
            .navigationTitle("Try It")
            .navigationBarTitleDisplayMode(.inline)
            .safeAreaInset(edge: .top) {
                HStack(spacing: 8) {
                    TextField("Enter a URL", text: $urlString)
                        .textFieldStyle(.roundedBorder)
                        .keyboardType(.URL)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                        .onSubmit(load)

                    Button("Go", action: load)
                }
                .padding(.horizontal)
                .padding(.top, 8)
                .background(.bar)
            }
            .safeAreaInset(edge: .bottom) {
                HStack {
                    Button {
                        goBackTrigger += 1
                    } label: {
                        Image(systemName: "chevron.left")
                            .font(.title3)
                    }
                    .disabled(!canGoBack)

                    Spacer()

                    Text("Swipe from the left edge, or tap ‹, to go back")
                        .font(.footnote)
                        .foregroundStyle(.secondary)

                    Spacer()

                    Button {
                        goForwardTrigger += 1
                    } label: {
                        Image(systemName: "chevron.right")
                            .font(.title3)
                    }
                    .disabled(!canGoForward)
                }
                .padding()
                .background(.bar)
            }
        }
    }

    private func load() {
        var value = urlString.trimmingCharacters(in: .whitespacesAndNewlines)
        if !value.contains("://") {
            value = "https://" + value
        }
        pendingURL = URL(string: value)
    }
}

private struct WebView: UIViewRepresentable {
    let url: URL?
    let goBackTrigger: Int
    let goForwardTrigger: Int
    @Binding var canGoBack: Bool
    @Binding var canGoForward: Bool
    @Binding var isLoading: Bool

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.allowsBackForwardNavigationGestures = true
        webView.navigationDelegate = context.coordinator
        if let url {
            context.coordinator.lastLoadedURL = url
            webView.load(URLRequest(url: url))
        }
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {
        if let url, context.coordinator.lastLoadedURL != url {
            context.coordinator.lastLoadedURL = url
            webView.load(URLRequest(url: url))
        }
        if context.coordinator.lastGoBackTrigger != goBackTrigger {
            context.coordinator.lastGoBackTrigger = goBackTrigger
            webView.goBack()
        }
        if context.coordinator.lastGoForwardTrigger != goForwardTrigger {
            context.coordinator.lastGoForwardTrigger = goForwardTrigger
            webView.goForward()
        }
    }

    final class Coordinator: NSObject, WKNavigationDelegate {
        let parent: WebView
        var lastLoadedURL: URL?
        var lastGoBackTrigger = 0
        var lastGoForwardTrigger = 0

        init(_ parent: WebView) {
            self.parent = parent
        }

        func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
            parent.isLoading = true
        }

        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            parent.isLoading = false
            parent.canGoBack = webView.canGoBack
            parent.canGoForward = webView.canGoForward
        }

        func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
            parent.isLoading = false
        }

        func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
            parent.isLoading = false
        }
    }
}
