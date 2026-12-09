import SwiftUI
import WebKit
import UIKit

struct WebGameView: UIViewRepresentable {
    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        config.mediaTypesRequiringUserActionForPlayback = []
        config.userContentController.add(context.coordinator, name: "haptic")

        let webView = WKWebView(frame: .zero, configuration: config)
        webView.scrollView.isScrollEnabled = false
        webView.scrollView.bounces = false
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.isOpaque = false
        webView.backgroundColor = UIColor(red: 0.95, green: 0.96, blue: 1.0, alpha: 1.0)

        if let url = Bundle.main.url(forResource: "index", withExtension: "html", subdirectory: "Resources") ??
                     Bundle.main.url(forResource: "index", withExtension: "html") {
            webView.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        }
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}

    final class Coordinator: NSObject, WKScriptMessageHandler {
        private let lightGen = UIImpactFeedbackGenerator(style: .light)
        private let mediumGen = UIImpactFeedbackGenerator(style: .medium)

        override init() {
            super.init()
            lightGen.prepare()
            mediumGen.prepare()
        }

        func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
            guard message.name == "haptic" else { return }
            let style = (message.body as? [String: Any])?["style"] as? String ?? "light"
            DispatchQueue.main.async {
                if style == "medium" {
                    self.mediumGen.impactOccurred(intensity: 0.9)
                    self.mediumGen.prepare()
                } else {
                    self.lightGen.impactOccurred(intensity: 0.78)
                    self.lightGen.prepare()
                }
            }
        }
    }
}
