# 🚀 Markdown Reader & Rich Text Converter (macOS)

A lightweight, native macOS desktop application built using **SwiftUI**, **AppKit**, and **WebKit**. It provides a distraction-free environment for reading and editing Markdown, with instant preview capabilities and a **one-click compilation** to native macOS Rich Text clipboard format.

---

## ✨ Features

* **⚡ Purely Native & Lightweight**: Compiles into a native binary bundle size of `< 5MB`. Launces instantly and has extremely low CPU/memory footprint.
* **✍️ Real-time Split Preview**: A side-by-side editing workspace showing raw Markdown on the left and beautifully rendered HTML on the right. Both panels can be toggled on/off to adapt to your workflow.
* **📋 Markdown to Rich Text Clipboard Translation**: Converts markdown structure into `NSAttributedString` containing standard formatting (custom spacing, headers, bold/italics, lists, links, and code highlights) and writes `.rtf`, `.html`, and plain text to the clipboard. Copy once, and paste formatted text directly into **Apple Mail**, **Apple Pages**, **Microsoft Word**, **Outlook**, or **Slack**.
* **📁 Full File Controls**:
  * Import markdown via system file selectors or by simply **dragging-and-dropping** any `.md` or `.txt` file onto the window.
  * Auto-tracks changes with an "Unsaved Changes" indicator.
  * Save and Save As workflows.
  * **Export to RTF**: Save documents directly as native `.rtf` files.
* **🎨 Modern Themes**:
  * **GitHub Light**: Clean white aesthetic with border outlines.
  * **GitHub Dark**: Sleek dark slate layout matching GitHub's codebase view.
  * **Solarized Dark**: Organic warm-teal palette designed to be easy on the eyes.
  * **Cyberpunk**: A retro-futuristic dark violet mode featuring glowing neon-magenta headings and neon-cyan monospace text.

---

## 🛠️ Architecture

```
                                  +-----------------------+
                                  |   Markdown Document   |
                                  +-----------+-----------+
                                              |
                                              v (Swift line parser)
                                  +-----------+-----------+
                                  |      HTML String      |
                                  +-----+-----------+-----+
                                        |           |
               (Renders dynamically)    |           |    (Translates styles)
                                        v           v
                          +-------------+--+     +--+-------------+
                          |   WKWebView    |     | NSAttributedString |
                          |   (Preview)    |     +--------+-------+
                          +----------------+              |
                                                          v (Populates clipboards)
                                                 +--------+-------+
                                                 |  NSPasteboard  |
                                                 | (RTF/HTML/Text)|
                                                 +----------------+
```

---

## 🚀 Quick Start & Building

### Prerequisites
* macOS 14.0 or newer
* Xcode Command Line Tools (`swiftc` compiler must be installed)

### 1. Build the Application
We've provided a simple build script that handles compilation and structures the native `.app` bundle:
```bash
./build.sh
```

### 2. Run the App
To open the compiled application bundle:
```bash
open "Markdown Reader.app"
```

---

## 📖 Usage Guide

1. **Open/Drop a File**: Click **Open** in the toolbar or drag any `.md` file onto the workspace.
2. **Select a Theme**: Use the theme dropdown in the top-right toolbar to match your mood (e.g., Cyberpunk for high-contrast coding sessions).
3. **Format & Copy**: Click the gradient **Copy Rich Text** button in the top toolbar to automatically convert the Markdown and copy it.
4. **Paste Anywhere**: Go to Apple Mail, Pages, Word, Outlook, or Google Docs, and press `Cmd + V`. The headers, links, code snippets, and lists will paste beautifully with their formats preserved!
5. **Export to Rich Text File**: Click **Export RTF** to compile the document into a portable `.rtf` file.
