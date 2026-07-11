// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

@main
struct ClipboardHistory {
    @MainActor
    static func main() {
        let database = ClipboardDatabase()
        let watcher = ClipboardWatcher(
            database: database
        )
        watcher.start()
    }
}
