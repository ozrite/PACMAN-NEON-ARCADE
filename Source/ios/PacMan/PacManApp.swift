// Native iPhone/iPad host. Add index.html to the same app target.
import SwiftUI
import WebKit

@main
struct PacManApp: App {
    var body: some Scene {
        WindowGroup {
            WebGameView()
                .preferredColorScheme(.dark)
                .background(Color.black)
        }
    }
}

struct WebGameView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.isOpaque = false
        webView.backgroundColor = .black
        webView.scrollView.isScrollEnabled = false
        webView.scrollView.bounces = false
        webView.contentMode = .scaleToFill
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {
        guard webView.url == nil,
              let gameFile = Bundle.main.url(forResource: "index", withExtension: "html") else {
            return
        }
        webView.loadFileURL(gameFile, allowingReadAccessTo: gameFile.deletingLastPathComponent())
    }
}
