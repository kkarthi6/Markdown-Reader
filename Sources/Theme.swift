import SwiftUI

public struct AppTheme: Identifiable, Equatable, Hashable {
    public let id: String
    public let name: String
    public let isDark: Bool
    
    // SwiftUI Colors for the Editor & UI Panels
    public let editorBackground: Color
    public let editorTextColor: Color
    public let cursorColor: Color
    public let toolbarBackground: Color
    public let sidebarBackground: Color
    public let accentColor: Color
    
    // CSS Stylesheet for WebView rendering
    public let css: String
    
    public static let githubLight = AppTheme(
        id: "github-light",
        name: "GitHub Light",
        isDark: false,
        editorBackground: Color(white: 1.0),
        editorTextColor: Color(white: 0.15),
        cursorColor: .black,
        toolbarBackground: Color(white: 0.96),
        sidebarBackground: Color(white: 0.97),
        accentColor: Color(red: 0.03, green: 0.45, blue: 0.9),
        css: """
        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Helvetica, Arial, sans-serif, "Apple Color Emoji";
            font-size: 15px;
            line-height: 1.6;
            color: #24292e;
            background-color: #ffffff;
            padding: 28px;
            margin: 0;
        }
        h1, h2, h3, h4, h5, h6 {
            margin-top: 24px;
            margin-bottom: 16px;
            font-weight: 600;
            line-height: 1.25;
            color: #24292e;
        }
        h1 { font-size: 2em; border-bottom: 1px solid #eaecef; padding-bottom: 0.3em; }
        h2 { font-size: 1.5em; border-bottom: 1px solid #eaecef; padding-bottom: 0.3em; }
        h3 { font-size: 1.25em; }
        h4 { font-size: 1em; }
        a { color: #0366d6; text-decoration: none; }
        a:hover { text-decoration: underline; }
        code {
            font-family: SFMono-Regular, Consolas, "Liberation Mono", Menlo, monospace;
            font-size: 85%;
            background-color: rgba(27,31,35,0.05);
            padding: 0.2em 0.4em;
            border-radius: 3px;
        }
        pre {
            font-family: SFMono-Regular, Consolas, "Liberation Mono", Menlo, monospace;
            padding: 16px;
            overflow: auto;
            font-size: 85%;
            line-height: 1.45;
            background-color: #f6f8fa;
            border-radius: 6px;
        }
        pre code {
            background-color: transparent;
            padding: 0;
            font-size: 100%;
        }
        blockquote {
            padding: 0 1em;
            color: #6a737d;
            border-left: 0.25em solid #dfe2e5;
            margin: 0 0 16px 0;
        }
        hr {
            height: 0.25em;
            padding: 0;
            margin: 24px 0;
            background-color: #e1e4e8;
            border: 0;
        }
        ul, ol {
            padding-left: 2em;
            margin-top: 0;
            margin-bottom: 16px;
        }
        li {
            margin-top: 0.25em;
        }
        table {
            border-spacing: 0;
            border-collapse: collapse;
            margin-top: 0;
            margin-bottom: 16px;
            width: 100%;
        }
        table th, table td {
            padding: 6px 13px;
            border: 1px solid #dfe2e5;
        }
        table tr {
            background-color: #fff;
            border-top: 1px solid #c6cbd1;
        }
        table tr:nth-child(2n) {
            background-color: #f6f8fa;
        }
        """
    )
    
    public static let githubDark = AppTheme(
        id: "github-dark",
        name: "GitHub Dark",
        isDark: true,
        editorBackground: Color(red: 0.05, green: 0.07, blue: 0.09),
        editorTextColor: Color(red: 0.85, green: 0.89, blue: 0.93),
        cursorColor: Color(red: 0.35, green: 0.65, blue: 1.0),
        toolbarBackground: Color(red: 0.08, green: 0.1, blue: 0.13),
        sidebarBackground: Color(red: 0.06, green: 0.08, blue: 0.1),
        accentColor: Color(red: 0.23, green: 0.54, blue: 0.96),
        css: """
        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Helvetica, Arial, sans-serif, "Apple Color Emoji";
            font-size: 15px;
            line-height: 1.6;
            color: #c9d1d9;
            background-color: #0d1117;
            padding: 28px;
            margin: 0;
        }
        h1, h2, h3, h4, h5, h6 {
            margin-top: 24px;
            margin-bottom: 16px;
            font-weight: 600;
            line-height: 1.25;
            color: #f0f6fc;
        }
        h1 { font-size: 2em; border-bottom: 1px solid #21262d; padding-bottom: 0.3em; }
        h2 { font-size: 1.5em; border-bottom: 1px solid #21262d; padding-bottom: 0.3em; }
        h3 { font-size: 1.25em; }
        h4 { font-size: 1em; }
        a { color: #58a6ff; text-decoration: none; }
        a:hover { text-decoration: underline; }
        code {
            font-family: SFMono-Regular, Consolas, "Liberation Mono", Menlo, monospace;
            font-size: 85%;
            background-color: rgba(110,118,129,0.3);
            padding: 0.2em 0.4em;
            border-radius: 3px;
        }
        pre {
            font-family: SFMono-Regular, Consolas, "Liberation Mono", Menlo, monospace;
            padding: 16px;
            overflow: auto;
            font-size: 85%;
            line-height: 1.45;
            background-color: #161b22;
            border-radius: 6px;
            border: 1px solid #30363d;
        }
        pre code {
            background-color: transparent;
            padding: 0;
            font-size: 100%;
        }
        blockquote {
            padding: 0 1em;
            color: #8b949e;
            border-left: 0.25em solid #30363d;
            margin: 0 0 16px 0;
        }
        hr {
            height: 0.25em;
            padding: 0;
            margin: 24px 0;
            background-color: #30363d;
            border: 0;
        }
        ul, ol {
            padding-left: 2em;
            margin-top: 0;
            margin-bottom: 16px;
        }
        li {
            margin-top: 0.25em;
        }
        table {
            border-spacing: 0;
            border-collapse: collapse;
            margin-top: 0;
            margin-bottom: 16px;
            width: 100%;
        }
        table th, table td {
            padding: 6px 13px;
            border: 1px solid #30363d;
        }
        table tr {
            background-color: #0d1117;
            border-top: 1px solid #21262d;
        }
        table tr:nth-child(2n) {
            background-color: #161b22;
        }
        """
    )
    
    public static let solarizedDark = AppTheme(
        id: "solarized-dark",
        name: "Solarized Dark",
        isDark: true,
        editorBackground: Color(red: 0.0, green: 0.17, blue: 0.21),
        editorTextColor: Color(red: 0.52, green: 0.6, blue: 0.62),
        cursorColor: Color(red: 0.73, green: 0.24, blue: 0.11),
        toolbarBackground: Color(red: 0.03, green: 0.21, blue: 0.26),
        sidebarBackground: Color(red: 0.02, green: 0.19, blue: 0.24),
        accentColor: Color(red: 0.15, green: 0.68, blue: 0.38),
        css: """
        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Helvetica, Arial, sans-serif;
            font-size: 15px;
            line-height: 1.6;
            color: #839496;
            background-color: #002b36;
            padding: 28px;
            margin: 0;
        }
        h1, h2, h3, h4, h5, h6 {
            margin-top: 24px;
            margin-bottom: 16px;
            font-weight: 600;
            line-height: 1.25;
            color: #93a1a1;
        }
        h1 { font-size: 2em; border-bottom: 1px solid #586e75; padding-bottom: 0.3em; }
        h2 { font-size: 1.5em; border-bottom: 1px solid #586e75; padding-bottom: 0.3em; }
        h3 { font-size: 1.25em; }
        a { color: #268bd2; text-decoration: none; }
        a:hover { text-decoration: underline; }
        code {
            font-family: SFMono-Regular, Consolas, "Liberation Mono", Menlo, monospace;
            font-size: 85%;
            background-color: #073642;
            color: #859900;
            padding: 0.2em 0.4em;
            border-radius: 3px;
        }
        pre {
            font-family: SFMono-Regular, Consolas, "Liberation Mono", Menlo, monospace;
            padding: 16px;
            overflow: auto;
            font-size: 85%;
            line-height: 1.45;
            background-color: #073642;
            border-radius: 6px;
            border: 1px solid #586e75;
            color: #93a1a1;
        }
        pre code {
            background-color: transparent;
            color: inherit;
            padding: 0;
            font-size: 100%;
        }
        blockquote {
            padding: 0 1em;
            color: #586e75;
            border-left: 0.25em solid #586e75;
            margin: 0 0 16px 0;
        }
        hr {
            height: 0.25em;
            padding: 0;
            margin: 24px 0;
            background-color: #586e75;
            border: 0;
        }
        ul, ol {
            padding-left: 2em;
            margin-top: 0;
            margin-bottom: 16px;
        }
        """
    )
    
    public static let cyberpunk = AppTheme(
        id: "cyberpunk",
        name: "Cyberpunk",
        isDark: true,
        editorBackground: Color(red: 0.04, green: 0.0, blue: 0.06),
        editorTextColor: Color(red: 0.0, green: 0.9, blue: 1.0),
        cursorColor: Color(red: 1.0, green: 0.0, blue: 0.5),
        toolbarBackground: Color(red: 0.08, green: 0.02, blue: 0.12),
        sidebarBackground: Color(red: 0.06, green: 0.01, blue: 0.09),
        accentColor: Color(red: 1.0, green: 0.0, blue: 0.5),
        css: """
        body {
            font-family: "Courier New", Courier, monospace;
            font-size: 15px;
            line-height: 1.6;
            color: #00ffcc;
            background-color: #0f051d;
            padding: 28px;
            margin: 0;
        }
        h1, h2, h3, h4, h5, h6 {
            margin-top: 24px;
            margin-bottom: 16px;
            font-weight: bold;
            line-height: 1.25;
            color: #ff007f;
            text-shadow: 0 0 5px #ff007f;
            text-transform: uppercase;
        }
        h1 { font-size: 2em; border-bottom: 2px solid #ff007f; padding-bottom: 0.3em; }
        h2 { font-size: 1.5em; border-bottom: 1px dashed #ff007f; padding-bottom: 0.3em; }
        h3 { font-size: 1.25em; }
        a { color: #ffff00; text-decoration: none; text-shadow: 0 0 2px #ffff00; }
        a:hover { text-decoration: underline; background-color: #ff007f; color: #000; }
        code {
            font-family: monospace;
            font-size: 90%;
            background-color: #1a0b2e;
            color: #00ffcc;
            padding: 0.2em 0.4em;
            border: 1px solid #ff007f;
            border-radius: 3px;
        }
        pre {
            font-family: monospace;
            padding: 16px;
            overflow: auto;
            font-size: 85%;
            line-height: 1.45;
            background-color: #1a0b2e;
            border-radius: 6px;
            border: 1px solid #ff007f;
            box-shadow: 0 0 8px #ff007f;
        }
        pre code {
            background-color: transparent;
            border: none;
            padding: 0;
            font-size: 100%;
        }
        blockquote {
            padding: 0 1em;
            color: #ff007f;
            border-left: 0.25em solid #00ffcc;
            margin: 0 0 16px 0;
            background-color: rgba(0,255,204,0.05);
        }
        hr {
            height: 2px;
            padding: 0;
            margin: 24px 0;
            background-color: #ff007f;
            border: 0;
            box-shadow: 0 0 5px #ff007f;
        }
        ul, ol {
            padding-left: 2em;
            margin-top: 0;
            margin-bottom: 16px;
        }
        """
    )
    
    public static let allThemes: [AppTheme] = [.githubLight, .githubDark, .solarizedDark, .cyberpunk]
}
