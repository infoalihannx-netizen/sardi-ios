import SwiftUI
import WebKit

private let home = URL(string: "https://music.out-albion.com.tr/?sardi=ios")!

struct WebView: UIViewRepresentable {
    func makeCoordinator() -> Coordinator { Coordinator() }

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        config.allowsPictureInPictureMediaPlayback = true
        config.mediaTypesRequiringUserActionForPlayback = []
        let web = WKWebView(frame: .zero, configuration: config)
        web.navigationDelegate = context.coordinator
        web.uiDelegate = context.coordinator
        web.isOpaque = false
        web.backgroundColor = .black
        web.load(URLRequest(url: home))
        return web
    }

    func updateUIView(_ web: WKWebView, context: Context) {}

    final class Coordinator: NSObject, WKNavigationDelegate, WKUIDelegate {
        // Site dışı bağlantılar Safari'de açılır.
        func webView(_ web: WKWebView, decidePolicyFor action: WKNavigationAction,
                     decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
            if let url = action.request.url, action.targetFrame?.isMainFrame == true,
               url.scheme?.hasPrefix("http") == true, url.host != home.host {
                UIApplication.shared.open(url)
                decisionHandler(.cancel)
            } else {
                decisionHandler(.allow)
            }
        }

        func webView(_ web: WKWebView, createWebViewWith configuration: WKWebViewConfiguration,
                     for action: WKNavigationAction, windowFeatures: WKWindowFeatures) -> WKWebView? {
            if let url = action.request.url { UIApplication.shared.open(url) }
            return nil
        }

        func webView(_ web: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
            if (error as NSError).code == NSURLErrorCancelled { return }
            web.loadHTMLString("<meta name=viewport content='width=device-width'><body style='background:#000;color:#fff;font:18px -apple-system;text-align:center;padding-top:40vh'>Bağlantı kurulamadı.<p><a style='color:#fc7' href='\(home.absoluteString)'>Tekrar dene</a>", baseURL: nil)
        }

        func webViewWebContentProcessDidTerminate(_ web: WKWebView) { web.load(URLRequest(url: home)) }
    }
}
