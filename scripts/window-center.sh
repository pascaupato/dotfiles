#!/bin/bash
# Size a new Anki or Passwords window relative to the screen and center it.
# Run by AeroSpace on every focus change; floating is set in aerospace.toml.

WIDTH_RATIO=0.5
HEIGHT_RATIO=0.6
LOG="$HOME/Library/Logs/window-center.log"
SEEN="$HOME/Library/Caches/centered-windows"

# Only act on a window of these apps that hasn't been centered yet, so manual moves stick
read -r id app title < <(/opt/homebrew/bin/aerospace list-windows --focused --format '%{window-id} %{app-bundle-id} %{window-title}' </dev/null)
[[ $app == net.ankiweb.launcher || $app == com.apple.Passwords ]] || exit 0
grep -qx "$id" "$SEEN" 2>/dev/null && exit 0

osascript -l JavaScript - "$WIDTH_RATIO" "$HEIGHT_RATIO" "$title" "$app" 2>"$LOG" <<'JXA' && echo "$id" >>"$SEEN"
ObjC.import('AppKit')

function run([widthRatio, heightRatio, title, app]) {
  const shell = Application.currentApplication()
  shell.includeStandardAdditions = true
  const aerospace = args => shell.doShellScript(`/opt/homebrew/bin/aerospace ${args} </dev/null`)

  // 1-based NSScreen index of the focused monitor
  const index = Number(aerospace("list-monitors --focused --format '%{monitor-appkit-nsscreen-screens-id}'"))
  // Look the app up by pid: Anki runs as a Python process, so its name is no help
  const pid = Number(aerospace(`list-windows --monitor all --app-bundle-id ${app} --format '%{app-pid}'`).split('\r')[0])

  const screens = $.NSScreen.screens.js
  const visible = screens[index - 1].visibleFrame // excludes menu bar and Dock

  const width = Math.round(visible.size.width * widthRatio)
  const height = Math.round(visible.size.height * heightRatio)
  const x = Math.round(visible.origin.x + (visible.size.width - width) / 2)
  // AppKit measures y from the bottom of the primary screen, System Events from its top
  const top = screens[0].frame.size.height - visible.origin.y - visible.size.height
  const y = Math.round(top + (visible.size.height - height) / 2)

  const process = Application('System Events').processes.whose({ unixId: pid })[0]
  // Match by title: while starting up, Anki's first window can be a small loading one.
  // Popups don't match either, unlike real windows they can't be minimized.
  // (The subrole is no help, Anki's main window reports itself as a dialog.)
  const find = () => process.windows().find(w =>
    w.name() === title && w.buttons().some(button => button.subrole() === 'AXMinimizeButton'))

  let window
  for (let i = 0; i < 10 && !(window = find()); i++) delay(0.1)
  // Failing leaves the window unmarked, so it is tried again on its next focus
  if (!window) throw new Error(`no resizable window titled "${title}"`)

  window.position = [x, y]
  window.size = [width, height]
}
JXA
