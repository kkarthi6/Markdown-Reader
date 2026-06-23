import Foundation

public struct MarkdownParser {
    public static func parse(_ markdown: String) -> String {
        var html = ""
        let lines = markdown.components(separatedBy: .newlines)
        
        var inCodeBlock = false
        var codeBlockLanguage = ""
        var codeBlockContent = ""
        
        var inUnorderedList = false
        var inOrderedList = false
        var inBlockquote = false
        
        var currentParagraph = ""
        
        func closeListsAndBlockquotes() {
            if inUnorderedList {
                html += "</ul>\n"
                inUnorderedList = false
            }
            if inOrderedList {
                html += "</ol>\n"
                inOrderedList = false
            }
            if inBlockquote {
                html += "</blockquote>\n"
                inBlockquote = false
            }
        }
        
        func closeParagraph() {
            if !currentParagraph.isEmpty {
                html += "<p>\(parseInline(currentParagraph))</p>\n"
                currentParagraph = ""
            }
        }
        
        for rawLine in lines {
            let line = rawLine.trimmingCharacters(in: .whitespaces)
            
            // Fenced code blocks
            if rawLine.hasPrefix("```") {
                if inCodeBlock {
                    // Close code block
                    html += "<pre><code"
                    if !codeBlockLanguage.isEmpty {
                        html += " class=\"language-\(codeBlockLanguage)\""
                    }
                    html += ">\(escapeHTML(codeBlockContent))</code></pre>\n"
                    inCodeBlock = false
                    codeBlockLanguage = ""
                    codeBlockContent = ""
                } else {
                    // Open code block
                    closeParagraph()
                    closeListsAndBlockquotes()
                    inCodeBlock = true
                    let lang = rawLine.dropFirst(3).trimmingCharacters(in: .whitespacesAndNewlines)
                    codeBlockLanguage = lang
                }
                continue
            }
            
            if inCodeBlock {
                if !codeBlockContent.isEmpty {
                    codeBlockContent += "\n"
                }
                codeBlockContent += rawLine
                continue
            }
            
            // Empty line
            if line.isEmpty {
                closeParagraph()
                closeListsAndBlockquotes()
                continue
            }
            
            // Headers
            if line.hasPrefix("#") {
                closeParagraph()
                closeListsAndBlockquotes()
                
                let words = line.components(separatedBy: .whitespaces)
                if let firstWord = words.first, firstWord.allSatisfy({ $0 == "#" }) {
                    let level = firstWord.count
                    let headerText = line.dropFirst(level).trimmingCharacters(in: .whitespaces)
                    html += "<h\(level)>\(parseInline(headerText))</h\(level)>\n"
                    continue
                }
            }
            
            // Horizontal rule
            if line == "---" || line == "***" || line == "___" {
                closeParagraph()
                closeListsAndBlockquotes()
                html += "<hr />\n"
                continue
            }
            
            // Blockquotes
            if line.hasPrefix(">") {
                closeParagraph()
                if !inBlockquote {
                    closeListsAndBlockquotes()
                    html += "<blockquote>\n"
                    inBlockquote = true
                }
                let quoteText = line.dropFirst().trimmingCharacters(in: .whitespaces)
                html += "<p>\(parseInline(quoteText))</p>\n"
                continue
            } else if inBlockquote {
                html += "</blockquote>\n"
                inBlockquote = false
            }
            
            // Unordered Lists
            if line.hasPrefix("- ") || line.hasPrefix("* ") || line.hasPrefix("+ ") {
                closeParagraph()
                if inOrderedList {
                    html += "</ol>\n"
                    inOrderedList = false
                }
                if !inUnorderedList {
                    html += "<ul>\n"
                    inUnorderedList = true
                }
                let itemText = line.dropFirst(2).trimmingCharacters(in: .whitespaces)
                html += "<li>\(parseInline(itemText))</li>\n"
                continue
            }
            
            // Ordered Lists (matching digits followed by dot and space, e.g. "1. ")
            if let dotIndex = line.firstIndex(of: "."), dotIndex != line.startIndex {
                let prefix = line[..<dotIndex]
                if prefix.allSatisfy({ $0.isNumber }) && line[line.index(after: dotIndex)...].hasPrefix(" ") {
                    closeParagraph()
                    if inUnorderedList {
                        html += "</ul>\n"
                        inUnorderedList = false
                    }
                    if !inOrderedList {
                        html += "<ol>\n"
                        inOrderedList = true
                    }
                    let itemText = line[line.index(after: line.index(after: dotIndex))...].trimmingCharacters(in: .whitespaces)
                    html += "<li>\(parseInline(itemText))</li>\n"
                    continue
                }
            }
            
            // Regular Paragraph / Inline text continuation
            closeListsAndBlockquotes()
            
            if !currentParagraph.isEmpty {
                currentParagraph += " "
            }
            currentParagraph += line
        }
        
        // Final cleanup
        closeParagraph()
        closeListsAndBlockquotes()
        
        return html
    }
    
    private static func parseInline(_ text: String) -> String {
        var result = escapeHTML(text)
        
        // Images: ![alt](url)
        result = replaceRegex(pattern: "!\\[(.*?)\\]\\((.*?)\\)", in: result, template: "<img src=\"$2\" alt=\"$1\" />")
        
        // Links: [text](url)
        result = replaceRegex(pattern: "(?<!\\!)\\[(.*?)\\]\\((.*?)\\)", in: result, template: "<a href=\"$2\">$1</a>")
        
        // Bold: **text** or __text__
        result = replaceRegex(pattern: "\\*\\*(.*?)\\*\\*", in: result, template: "<strong>$1</strong>")
        result = replaceRegex(pattern: "__(.*?)__", in: result, template: "<strong>$1</strong>")
        
        // Italic: *text* or _text_
        result = replaceRegex(pattern: "\\*(.*?)\\*", in: result, template: "<em>$1</em>")
        result = replaceRegex(pattern: "_(.*?)_", in: result, template: "<em>$1</em>")
        
        // Inline code: `code`
        result = replaceRegex(pattern: "`(.*?)`", in: result, template: "<code>$1</code>")
        
        // Strikethrough: ~~text~~
        result = replaceRegex(pattern: "~~(.*?)~~", in: result, template: "<del>$1</del>")
        
        return result
    }
    
    private static func escapeHTML(_ text: String) -> String {
        return text
            .replacingOccurrences(of: "&", with: "&amp;")
            .replacingOccurrences(of: "<", with: "&lt;")
            .replacingOccurrences(of: ">", with: "&gt;")
            .replacingOccurrences(of: "\"", with: "&quot;")
            .replacingOccurrences(of: "'", with: "&#39;")
    }
    
    private static func replaceRegex(pattern: String, in text: String, template: String) -> String {
        guard let regex = try? NSRegularExpression(pattern: pattern, options: []) else { return text }
        let range = NSRange(text.startIndex..., in: text)
        return regex.stringByReplacingMatches(in: text, options: [], range: range, withTemplate: template)
    }
}
