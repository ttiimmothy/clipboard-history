import Foundation
import SQLite

@MainActor
final class ClipboardDatabase {
    let db: Connection

    let history = Table("history")

    let id = Expression<Int64>("id")
    let content = Expression<String>("content")
    let created = Expression<Date>("created")

    init() {
        let path =
        FileManager.default
            .homeDirectoryForCurrentUser
            .appendingPathComponent(
                ".clipboard-history/history.sqlite"
            )
            .path

        try? FileManager.default.createDirectory(
            atPath: NSString(string:path).deletingLastPathComponent, withIntermediateDirectories:true
        )
        db = try! Connection(path)

        try! db.run(
            history.create(ifNotExists:true){ t in
                t.column(id, primaryKey:true)
                t.column(content)
                t.column(created)
            }
        )
    }

    func insert(_ text:String){
        let exists =
        history.filter(content == text)
        if try! db.scalar(exists.count) > 0 {
            return
        }
        try! db.run(
            history.insert(
                content <- text,
                created <- Date()
            )
        )
        cleanup()
    }

    func cleanup(){
        let count =
        try! db.scalar(history.count)
        if count > 1000 {
            let remove = history.order(id.asc).limit(count - 1000)
            try! db.run(remove.delete())
        }
    }
}
