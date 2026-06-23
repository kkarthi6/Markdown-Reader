import AppKit

public struct RichTextEngine {
    
    /// Converts HTML string to NSAttributedString with customized default styling
    public static func htmlToAttributedString(_ html: String) -> NSAttributedString? {
        // We wrap the HTML in basic styling to make it look nice in standard copy-paste targets
        let styledHTML = """
        <html>
        <head>
        <style>
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif; font-size: 13pt; line-height: 1.5; color: #000000; }
        h1 { font-size: 20pt; font-weight: bold; margin-top: 16px; margin-bottom: 8px; }
        h2 { font-size: 16pt; font-weight: bold; margin-top: 14px; margin-bottom: 6px; }
        h3 { font-size: 14pt; font-weight: bold; margin-top: 12px; margin-bottom: 6px; }
        code { font-family: "Courier New", Courier, monospace; background-color: #f4f4f4; padding: 2px 4px; border-radius: 4px; font-size: 11pt; }
        pre { font-family: "Courier New", Courier, monospace; background-color: #f4f4f4; padding: 8px; border-radius: 4px; font-size: 11pt; display: block; white-space: pre; }
        blockquote { border-left: 4px solid #ccc; padding-left: 12px; margin-left: 0; color: #555; font-style: italic; }
        a { color: #0066cc; text-decoration: underline; }
        ul, ol { margin-top: 4px; margin-bottom: 4px; padding-left: 20px; }
        li { margin-bottom: 2px; }
        </style>
        </head>
        <body>
        \(html)
        </body>
        </html>
        """
        
        guard let data = styledHTML.data(using: .utf8) else { return nil }
        
        let options: [NSAttributedString.DocumentReadingOptionKey: Any] = [
            .documentType: NSAttributedString.DocumentType.html,
            .characterEncoding: String.Encoding.utf8.rawValue
        ]
        
        return try? NSAttributedString(data: data, options: options, documentAttributes: nil)
    }
    
    /// Copies the HTML and its corresponding Rich Text (RTF) to the general pasteboard
    @discardableResult
    public static func copyToClipboard(html: String, plainText: String) -> Bool {
        let pasteboard = NSPasteboard.general
        pasteboard.clearContents()
        
        let pboardItem = NSPasteboardItem()
        
        // 1. Generate RTF data
        if let attrString = htmlToAttributedString(html) {
            let range = NSRange(location: 0, length: attrString.length)
            if let rtfData = try? attrString.data(from: range, documentAttributes: [.documentType: NSAttributedString.DocumentType.rtf]) {
                pboardItem.setData(rtfData, forType: .rtf)
            }
        }
        
        // 2. Write HTML format
        if let htmlData = html.data(using: .utf8) {
            pboardItem.setData(htmlData, forType: .html)
        }
        
        // 3. Write plain text format
        pboardItem.setString(plainText, forType: .string)
        
        return pasteboard.writeObjects([pboardItem])
    }
    
    /// Converts NSAttributedString to RTF Data
    public static func rtfData(from attrString: NSAttributedString) -> Data? {
        let range = NSRange(location: 0, length: attrString.length)
        return try? attrString.data(from: range, documentAttributes: [.documentType: NSAttributedString.DocumentType.rtf])
    }
}
