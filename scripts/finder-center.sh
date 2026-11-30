#!/bin/bash
# Open Finder with its front window sized relative to the screen and centered.
# Only moves/resizes the window; floating is left to AeroSpace.

WIDTH_RATIO=0.5
HEIGHT_RATIO=0.6
LOG="$HOME/Library/Logs/finder-center.log"

# If positioning fails, log why and still open Finder
osascript -l JavaScript - "$WIDTH_RATIO" "$HEIGHT_RATIO" 2>"$LOG" <<'JXA' || open -a Finder
ObjC.import('AppKit')

function targetBounds(widthRatio, heightRatio) {
  const shell = Application.currentApplication()
  shell.includeStandardAdditions = true
  // 1-based NSScreen index of the focused monitor
  const index = Number(shell.doShellScript(
    "/opt/homebrew/bin/aerospace list-monitors --focused --format '%{monitor-appkit-nsscreen-screens-id}' </dev/null"))

  const screens = $.NSScreen.screens.js
  const visible = screens[index - 1].visibleFrame // excludes menu bar and Dock

  const width = Math.round(visible.size.width * widthRatio)
  const height = Math.round(visible.size.height * heightRatio)
  const x = Math.round(visible.origin.x + (visible.size.width - width) / 2)
  // AppKit measures y from the bottom of the primary screen, Finder from its top
  const top = screens[0].frame.size.height - visible.origin.y - visible.size.height
  const y = Math.round(top + (visible.size.height - height) / 2)

  return { x, y, width, height }
}

function run([widthRatio, heightRatio]) {
  const finder = Application('Finder')

  if (finder.running() && finder.finderWindows.length > 0) {
    finder.activate()
    // Let AeroSpace switch workspace and restore the window before moving it
    delay(0.2)
    const target = targetBounds(widthRatio, heightRatio)
    const current = finder.finderWindows[0].bounds()
    if (Object.keys(target).some(key => current[key] !== target[key])) {
      finder.finderWindows[0].bounds = target
    }
    return
  }

  // No window yet: compute first, so it is placed as soon as it exists
  const target = targetBounds(widthRatio, heightRatio)
  // reopen() does not reliably create a window, opening a folder does
  finder.open(Path($.NSHomeDirectory().js))
  for (let i = 0; i < 100 && finder.finderWindows.length === 0; i++) delay(0.01)
  if (finder.finderWindows.length > 0) finder.finderWindows[0].bounds = target
  finder.activate()
}
JXA
