import Foundation
import AppKit

@MainActor
final class ClipboardWatcher {
    private let database: ClipboardDatabase
    private let pasteboard: NSPasteboard
    private var lastChangeCount: Int
    private var timer: Timer?

    init(database: ClipboardDatabase) {
        self.database = database
        self.pasteboard = NSPasteboard.general
        self.lastChangeCount = pasteboard.changeCount
    }

    func start() {
        print("clipboard daemon started")
        timer = Timer.scheduledTimer(
            withTimeInterval: 1,
            repeats: true
        ) { [weak self] _ in
            Task { @MainActor in
                self?.checkClipboard()
            }
        }
        RunLoop.main.run()
    }

    private func checkClipboard() {
        if pasteboard.changeCount != lastChangeCount {
            lastChangeCount = pasteboard.changeCount
            if let text = pasteboard.string(forType: .string) {
                database.insert(text)
                print("saved clipboard:", text)
            }
        }
    }
}
