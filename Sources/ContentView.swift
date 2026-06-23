import SwiftUI
import UniformTypeIdentifiers
import WebKit

public struct ContentView: View {
    // State management
    @State private var markdownText: String = """
    # Markdown Reader & Converter
    
    Welcome to this lightweight, native macOS Markdown viewer!
    
    ## Key Features
    - **Live Render**: Edit Markdown on the left, see beautiful HTML rendering on the right instantly.
    - **Native Rich Text Copy**: Convert and copy to your clipboard to paste in Apple Mail, Pages, Outlook, etc.
    - **Modern Themes**: Choose from multiple styles like GitHub Light, GitHub Dark, Solarized, or Cyberpunk.
    - **Lightweight & Fast**: Built natively in SwiftUI for macOS.
    
    ## Basic Markdown Elements
    
    ### Inline Text Styles
    Here is **bold** text, *italic* text, and ~~strikethrough~~ text. You can also write `inline code` or links like [Google](https://google.com).
    
    ### Blockquotes
    > "Simplicity is the ultimate sophistication."
    > — Leonardo da Vinci
    
    ### Bullet Lists
    - Clean design systems
    - Micro-animations for high polish
    - Easy clipboard integration
    
    ### Numbered Lists
    1. Write your markdown file
    2. Click the gradient **Copy Rich Text** button
    3. Paste directly into your email or document editor!
    
    ### Code Block
    ```swift
    import SwiftUI
    
    struct WelcomeView: View {
        var body: some View {
            Text("Hello, World!")
                .padding()
                .background(Color.blue)
        }
    }
    ```
    
    Try editing this text or **drag and drop** a `.md` file here!
    """
    
    @State private var selectedTheme: AppTheme = .githubDark
    @State private var showEditor: Bool = true
    @State private var showPreview: Bool = true
    @State private var showCopiedToast: Bool = false
    @State private var currentFilePath: URL? = nil
    @State private var isModified: Bool = false
    @State private var isHoveringCopy: Bool = false
    
    var renderedHTML: String {
        return MarkdownParser.parse(markdownText)
    }
    
    public init() {}
    
    public var body: some View {
        ZStack {
            VStack(spacing: 0) {
                // Custom Modern Toolbar
                toolbarView
                    .background(selectedTheme.toolbarBackground)
                    .overlay(
                        Divider().background(selectedTheme.isDark ? Color.white.opacity(0.1) : Color.black.opacity(0.1)),
                        alignment: .bottom
                    )
                
                // Editor & Preview Workspace
                if !showEditor && !showPreview {
                    emptyWorkspaceView
                } else {
                    HSplitView {
                        // Editor Panel
                        if showEditor {
                            editorView
                                .frame(minWidth: 200, maxWidth: .infinity)
                        }
                        
                        // Preview Panel
                        if showPreview {
                            previewView
                                .frame(minWidth: 200, maxWidth: .infinity)
                        }
                    }
                    .background(selectedTheme.editorBackground)
                }
            }
            .frame(minWidth: 800, minHeight: 500)
            
            // Floating Clipboard Toast Notification
            if showCopiedToast {
                toastView
                    .transition(.move(edge: .top).combined(with: .opacity))
                    .zIndex(1)
            }
        }
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: showCopiedToast)
        // Drag and Drop support
        .onDrop(of: [.fileURL], isTargeted: nil) { providers in
            guard let provider = providers.first else { return false }
            _ = provider.loadObject(ofClass: URL.self) { url, error in
                if let fileURL = url {
                    DispatchQueue.main.async {
                        openFile(at: fileURL)
                    }
                }
            }
            return true
        }
    }
    
    // MARK: - Subviews
    
    private var toolbarView: some View {
        HStack(spacing: 16) {
            // File Management
            HStack(spacing: 8) {
                Button(action: openFile) {
                    Label("Open", systemImage: "doc.badge.plus")
                }
                .buttonStyle(.bordered)
                .help("Open Markdown File")
                
                Button(action: saveFile) {
                    Label("Save", systemImage: "square.and.arrow.down")
                }
                .buttonStyle(.bordered)
                .disabled(!isModified)
                .help("Save File")
                
                Button(action: exportAsRTF) {
                    Label("Export RTF", systemImage: "doc.richtext")
                }
                .buttonStyle(.bordered)
                .help("Export to Rich Text File (.rtf)")
            }
            
            Spacer()
            
            // Document Title
            VStack(alignment: .center, spacing: 2) {
                Text(currentFilePath?.lastPathComponent ?? "Untitled.md")
                    .font(.headline)
                    .foregroundColor(selectedTheme.editorTextColor)
                
                if isModified {
                    Text("Unsaved Changes")
                        .font(.caption2)
                        .foregroundColor(.orange)
                } else if currentFilePath != nil {
                    Text("Saved")
                        .font(.caption2)
                        .foregroundColor(.green.opacity(0.8))
                }
            }
            
            Spacer()
            
            // Layout Toggles
            HStack(spacing: 4) {
                Button(action: { showEditor.toggle() }) {
                    Image(systemName: "sidebar.left")
                        .foregroundColor(showEditor ? selectedTheme.accentColor : .secondary)
                }
                .buttonStyle(.plain)
                .padding(6)
                .background(showEditor ? selectedTheme.accentColor.opacity(0.15) : Color.clear)
                .cornerRadius(6)
                .help("Toggle Editor")
                
                Button(action: {
                    showEditor = true
                    showPreview = true
                }) {
                    Image(systemName: "square.split.2x1")
                        .foregroundColor((showEditor && showPreview) ? selectedTheme.accentColor : .secondary)
                }
                .buttonStyle(.plain)
                .padding(6)
                .background((showEditor && showPreview) ? selectedTheme.accentColor.opacity(0.15) : Color.clear)
                .cornerRadius(6)
                .help("Split View")
                
                Button(action: { showPreview.toggle() }) {
                    Image(systemName: "sidebar.right")
                        .foregroundColor(showPreview ? selectedTheme.accentColor : .secondary)
                }
                .buttonStyle(.plain)
                .padding(6)
                .background(showPreview ? selectedTheme.accentColor.opacity(0.15) : Color.clear)
                .cornerRadius(6)
                .help("Toggle Preview")
            }
            
            // Theme Selector
            Picker("", selection: $selectedTheme) {
                ForEach(AppTheme.allThemes) { theme in
                    Text(theme.name).tag(theme)
                }
            }
            .pickerStyle(.menu)
            .frame(width: 130)
            .help("Choose Styling Theme")
            
            // PRIMARY ACTION: Copy Rich Text
            Button(action: copyRichTextToClipboard) {
                HStack(spacing: 6) {
                    Image(systemName: "doc.on.clipboard")
                    Text("Copy Rich Text")
                        .fontWeight(.semibold)
                }
                .foregroundColor(.white)
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color(red: 0.9, green: 0.1, blue: 0.5), // Pinkish neon
                            Color(red: 0.5, green: 0.1, blue: 0.9)  // Purpleish neon
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .cornerRadius(8)
                .shadow(color: Color.purple.opacity(isHoveringCopy ? 0.4 : 0.2), radius: isHoveringCopy ? 8 : 4, x: 0, y: 2)
                .scaleEffect(isHoveringCopy ? 1.03 : 1.0)
            }
            .buttonStyle(.plain)
            .onHover { hovering in
                withAnimation(.easeOut(duration: 0.2)) {
                    isHoveringCopy = hovering
                }
            }
            .help("Copy formatted rich text to paste in Outlook, Mail, Pages, etc.")
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
    }
    
    private var editorView: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("MARKDOWN EDITOR")
                .font(.caption2)
                .fontWeight(.bold)
                .foregroundColor(selectedTheme.editorTextColor.opacity(0.5))
                .padding(.leading, 16)
                .padding(.top, 8)
                .padding(.bottom, 4)
            
            TextEditor(text: $markdownText)
                .font(.system(.body, design: .monospaced))
                .foregroundColor(selectedTheme.editorTextColor)
                .scrollContentBackground(.hidden)
                .background(selectedTheme.editorBackground)
                .padding(.horizontal, 10)
                .onChange(of: markdownText) { _, _ in
                    isModified = true
                }
        }
        .background(selectedTheme.editorBackground)
    }
    
    private var previewView: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Text("RICH TEXT PREVIEW")
                    .font(.caption2)
                    .fontWeight(.bold)
                    .foregroundColor(selectedTheme.editorTextColor.opacity(0.5))
                Spacer()
            }
            .padding(.leading, 16)
            .padding(.top, 8)
            .padding(.bottom, 4)
            .background(selectedTheme.editorBackground)
            
            WebView(html: renderedHTML, theme: selectedTheme)
                .background(selectedTheme.editorBackground)
        }
    }
    
    private var emptyWorkspaceView: some View {
        VStack(spacing: 12) {
            Image(systemName: "macwindow.slash")
                .font(.system(size: 48))
                .foregroundColor(.secondary)
            Text("Workspace is Empty")
                .font(.title3)
                .fontWeight(.semibold)
            Text("Enable the Editor or Preview pane in the toolbar to begin.")
                .font(.body)
                .foregroundColor(.secondary)
            Button("Reset Workspace Layout") {
                showEditor = true
                showPreview = true
            }
            .buttonStyle(.borderedProminent)
            .padding(.top, 8)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(selectedTheme.editorBackground)
    }
    
    private var toastView: some View {
        VStack {
            HStack(spacing: 8) {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.green)
                    .font(.system(size: 16))
                Text("Copied Rich Text to Clipboard!")
                    .foregroundColor(.white)
                    .font(.system(size: 13, weight: .medium))
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(
                Color.black.opacity(0.85)
            )
            .cornerRadius(20)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.white.opacity(0.15), lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(0.3), radius: 10, x: 0, y: 5)
            .padding(.top, 60) // Offset past the toolbar
            
            Spacer()
        }
    }
    
    // MARK: - Actions
    
    private func copyRichTextToClipboard() {
        let plainText = markdownText
        let html = renderedHTML
        
        let success = RichTextEngine.copyToClipboard(html: html, plainText: plainText)
        if success {
            showCopiedToast = true
            // Hide toast after 2 seconds
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                showCopiedToast = false
            }
        }
    }
    
    private func openFile() {
        let panel = NSOpenPanel()
        panel.allowedContentTypes = [
            .utf8PlainText,
            .text,
            .plainText,
            UTType(filenameExtension: "md") ?? .plainText,
            UTType(filenameExtension: "markdown") ?? .plainText
        ]
        panel.allowsMultipleSelection = false
        panel.canChooseDirectories = false
        panel.canChooseFiles = true
        
        if panel.runModal() == .OK {
            if let url = panel.url {
                openFile(at: url)
            }
        }
    }
    
    private func openFile(at url: URL) {
        do {
            let content = try String(contentsOf: url, encoding: .utf8)
            self.markdownText = content
            self.currentFilePath = url
            self.isModified = false
        } catch {
            print("Error opening file: \(error.localizedDescription)")
        }
    }
    
    private func saveFile() {
        guard let url = currentFilePath else {
            saveFileAs()
            return
        }
        do {
            try markdownText.write(to: url, atomically: true, encoding: .utf8)
            self.isModified = false
        } catch {
            print("Error saving file: \(error.localizedDescription)")
        }
    }
    
    private func saveFileAs() {
        let panel = NSSavePanel()
        panel.allowedContentTypes = [UTType(filenameExtension: "md") ?? .plainText]
        panel.nameFieldStringValue = currentFilePath?.lastPathComponent ?? "Untitled.md"
        
        if panel.runModal() == .OK {
            if let url = panel.url {
                do {
                    try markdownText.write(to: url, atomically: true, encoding: .utf8)
                    self.currentFilePath = url
                    self.isModified = false
                } catch {
                    print("Error saving file: \(error.localizedDescription)")
                }
            }
        }
    }
    
    private func exportAsRTF() {
        let panel = NSSavePanel()
        panel.allowedContentTypes = [.rtf]
        panel.nameFieldStringValue = currentFilePath?.deletingPathExtension().appendingPathExtension("rtf").lastPathComponent ?? "Untitled.rtf"
        
        if panel.runModal() == .OK {
            if let url = panel.url {
                let html = renderedHTML
                if let attrString = RichTextEngine.htmlToAttributedString(html),
                   let rtfData = RichTextEngine.rtfData(from: attrString) {
                    do {
                        try rtfData.write(to: url)
                    } catch {
                        print("Error writing RTF file: \(error.localizedDescription)")
                    }
                }
            }
        }
    }
}
