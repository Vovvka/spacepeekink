# SpacePeekInk guide

[Two-pane window](#two-pane-window) · [Editing](#editing) · [Finder previews](#choose-what-finder-previews) ·
[Terminal](#terminal) · [Updates](#updates) · [Limits](#limits)

## Two-pane window

Each side has its own folder. The first time you open a folder SpacePeekInk may not see, macOS asks: click Allow for
that folder, or select Macintosh HD first to allow the whole disk. The Go menu has Home, Downloads, Applications and
Go to Folder… (Command-Shift-G).

Click a column header to sort by name, size or date, and again to reverse. The View menu does the same, with Finder's
keys. Each side remembers its own order, and folders stay first. In the terminal, `o` changes the order and `O` reverses it.

| Key | Action |
| --- | --- |
| Tab | Switch side, also between previews and editors |
| Right / Left | Open the folder or archive / go up |
| Return / Backspace | Open, files too / go up |
| Space | Preview on the other side, following the selection. If that side is in use, preview here |
| Shift-Space | Preview on this side |
| Escape | Close the preview and show the folder again |
| F4 | Edit. In a text preview, `e` or `i` does the same |
| F3 | View in its own window |
| F5 / F6 | Copy / move to the other side |
| F7 / F2 / F8 | New folder / rename / move to Trash |

Moving into a preview with Tab keeps it on its file, so the other side can open another one. The folder behind a preview
shows through, blurred: Command-Option-P turns that off, Command-Option-[ and ] adjust it.

On a Mac keyboard, hold Fn for the F keys, or use the buttons and the File menu.

## Editing

The editor works like vim, in the window and in the terminal, and each side can have its own. It edits UTF-8 text up to 2 MB.

- Move: `h j k l w b e 0 ^ $ gg G { } % f t ; ,` with counts. Change: `i a o I A O x r d c y p > < ~ J . u Ctrl-R`,
  text objects such as `ciw` and `di"`, and `v` / `V` to select.
- Search: `/ ? n N * #`. Replace: `:%s/old/new/g`, with ordinary regular expressions.
- `:w` saves, `:q` closes, `:wq` does both, `:q!` throws changes away, `:e!` loads the file again.
- Command-S, Command-Z, Command-C and Command-V work too. `y` and `p` use the clipboard.

No macros, marks, named registers or block selection. Saving keeps permissions, tags and line endings, and refuses to
overwrite a file that another program changed. Files inside archives cannot be edited, and Finder previews never edit.

## Choose what Finder previews

Each group of files has its own switch in System Settings > General > Login Items & Extensions > Quick Look.
SpacePeekInk > Finder Previews… opens it and shows which other apps preview the same files. In the terminal:

```sh
spacepeekink types                # what is on, and which other apps claim the same files
spacepeekink types off archives
spacepeekink types use packages   # also offers to turn off other apps' previews of .pkg
```

When two apps preview the same type, macOS picks one and offers no setting for it. Turning off the other app's
preview is the only way to decide. The app itself keeps working.

## Terminal

```sh
spacepeekink                          # two panes, starting in this folder
spacepeekink file.pkg                 # view one file
spacepeekink -p file.dmg | less       # print the report
spacepeekink --page scripts file.pkg  # print one page
spacepeekink -d secret.yaml           # decode Base64
```

It has the same keys as the window, and letters for the F keys: `v` view, `e` edit, `c` copy, `m` move,
`n` new folder, `d` trash, `x` mark, `s` shell, `/` find, `q` quit. Press `?` for all of them.

Both sides work as in the window: Tab moves between folders, previews and editors, and each side can have its own.
`p` previews on this side, where the window has Shift-Space. The editor is the same one; `E` opens `$EDITOR` instead.
A terminal cannot blur, so the folder shows dimmed below the end of a short preview; `t` turns that off.
Closing the terminal window itself loses unsaved edits.

Command with an arrow key jumps to the top, bottom, left or right side in Finder previews and the window. A
terminal keeps Command for itself, so there use Option or Shift with an arrow, or `g` and `G`.

```sh
spacepeekink -p app.dmg --file Info.plist   # print a file from inside another one
```

## Updates

```sh
spacepeekink update --check   # only say whether there is a new version
spacepeekink update           # get it and open its installer
```

Updates come from this repository's [releases](https://github.com/Vovvka/spacepeekink/releases). The command opens the installer only
when Apple notarized it and the same developer signed it as the installed copy. A copy built on your Mac has no developer, so the first time it
shows who signed the release and asks.

If you installed with Homebrew, update with `brew upgrade --cask vovvka/spacepeekink/spacepeekink` instead.

The app itself has no network access and never looks for updates. SpacePeekInk > Updates from GitHub… opens the
releases page in your browser.

## Limits

- Folder previews stop after 50,000 items or about a second, and say so. Private folders such as Documents
  are not counted from outside, because macOS would ask for permission.
- Files inside others open up to 512 MB.
- Archives, packages and disk images open as a temporary copy, up to 2 GB, and are read-only. Nothing is mounted, installed
  or run. Links inside them are skipped, so an app copied out of one may be incomplete.
- Password-protected archives are listed, not opened.
- Package signatures cover the package index; the payload's own checksums are not recomputed.
- Signatures of apps inside a disk image are read, not verified.
- Encrypted images are identified, not opened.
- The findings describe what a file can do. They are not a malware verdict.
