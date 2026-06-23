import SwiftUI

@main
struct MarkdownReaderApp: App {
    public init() {}
    
    public var body: some Scene {
        WindowGroup {
            ContentView()
                .frame(minWidth: 900, minHeight: 600)
        }
        .windowStyle(.hiddenTitleBar) // Modern look with title integrated in the window structure
        .commands {
            SidebarCommands() // standard sidebar toggle support
        }
    }
}
