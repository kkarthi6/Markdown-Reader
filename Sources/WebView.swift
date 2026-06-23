import SwiftUI
import WebKit

public struct WebView: NSViewRepresentable {
    public let html: String
    public let theme: AppTheme
    
    public init(html: String, theme: AppTheme) {
        self.html = html
        self.theme = theme
    }
    
    public func makeNSView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        let webView = WKWebView(frame: .zero, configuration: configuration)
        
        // Disable scrolling bounce effects if preferred, but standard scroll is fine
        webView.setValue(false, forKey: "drawsBackground") // Matches HTML body background color transparently
        
        return webView
    }
    
    public func updateNSView(_ nsView: WKWebView, context: Context) {
        // We inject the HTML and CSS styling
        let styledHTML = """
        <!DOCTYPE html>
        <html>
        <head>
            <meta charset="utf-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <style>
                \(theme.css)
            </style>
        </head>
        <body>
            \(html)
        </body>
        </html>
        """
        
        nsView.loadHTMLString(styledHTML, baseURL: nil)
    }
}
