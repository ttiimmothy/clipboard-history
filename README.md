## Clipboard History

### Build

```bash
swift build -c release
```

### Launchctl

```bash
 launchctl load ~/Library/LaunchAgents/com.{username}.clipboard_history.plist
 ```

#### LaunchAgents file template

```xml
<?xml version="1.0" encoding="UTF-8"?>
<plist version="1.0">

<dict>
<key>Label</key>
<string>com.{username}.clipboard_history</string>
<key>ProgramArguments</key>
<array>
<string>{repository_pwd}/.build/release/clipboard_history</string>
</array>
<key>RunAtLoad</key>
<true/>
<key>KeepAlive</key>
<true/>
<key>StandardOutPath</key>
<string>/tmp/clipboard_history.log</string>
<key>StandardErrorPath</key>
<string>/tmp/clipboard_history.error.log</string>
</dict>
</plist>
```

### CLI file template (prerequisite: brew install peco)

```bash
#!/bin/sh

DB="$HOME/.clipboard-history/history.sqlite"
case "$1" in
history)

sqlite3 "$DB" \
"select id,content from history order by id desc;"

;;


pick)

sqlite3 "$DB" \
"select content from history order by id desc;" |
peco |
pbcopy

;;

esac
```

### CLI can be used

```bash
clip history
clip pick
```
