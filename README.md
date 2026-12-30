<p align="center"><img src="docs/images/icon.png" width="112" alt=""></p>
<h1 align="center">SpacePeekInk</h1>
<p align="center">Look inside config, archive, installer and program files on a Mac, without opening or running them.</p>

Press Space in Finder, use the two-pane window, or stay in the terminal. All three read the same formats.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/preview-dark.png">
  <img src="docs/images/preview-light.png" alt="SpacePeekInk's window: a file list on the left, a YAML file with syntax colours on the right">
</picture>

## What it shows

- **Text and config:** syntax colours and line numbers. JSON and NDJSON can be formatted.
  Files with no extension and dotfiles work too. Files over 1 MB show the first 1 MB.
- **Decode Base64:** a button that decodes the selected text, or every value it can find. Press it again
  on the result to decode another layer.
- **Apps:** version, signature and whether files changed since signing, permissions, background parts and
  helpers, entitlements. Also frameworks and other bundles.
- **Folders:** size, kinds, largest files.
- **Files inside files:** select any file in the Files list of a folder, app, archive, disk image or package to
  read it, also when it is several levels deep. Double-click gives it the whole window.
- **Archives:** ZIP, RAR, 7z, TAR, gzip, bzip2 and xz. Shows contents, links or names that point outside,
  and programs named like documents. Open one like a folder in the window or terminal.
- **Installer packages:** signature, contents, scripts, and script commands worth a closer look.
- **Disk images:** signature, volumes, files, and the apps inside, without mounting. HFS+ and APFS.
- **Mach-O programs:** architectures, signature, entitlements, libraries, imports, strings, and what the
  imports allow the program to do.
- **Certificates and profiles:** subject, dates and fingerprints; signed profiles are unwrapped.
- **Other binary files:** hex and strings.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/package-dark.png">
  <img src="docs/images/package-light.png" alt="An installer package: its signature, contents and a warning about its install script">
</picture>

## Install

Needs macOS 14 or later.

1. Download `SpacePeekInk.pkg` from [Releases](https://github.com/Vovvka/spacepeekink/releases) and open it. It installs the app and
   the `spacepeekink` terminal command.
2. Open SpacePeekInk once. It shows which Finder previews are on, and which other apps preview the same files.

Or with [Homebrew](https://brew.sh):

```sh
brew tap vovvka/spacepeekink https://github.com/Vovvka/spacepeekink
brew install --cask vovvka/spacepeekink/spacepeekink
```

Later, `spacepeekink update` gets the newest version, or `brew upgrade` if you used Homebrew. See [Updates](docs/guide.md#updates).

## Start here

| In the window | |
| --- | --- |
| Arrow keys | Move; Right opens a folder, archive, package or disk image, Left goes back |
| Tab | Switch side, also between previews and editors |
| Space | Preview on the other side |
| F4 | Edit, with vim keys |
| F5 / F6 / F8 | Copy / move to the other side / Trash |

```sh
spacepeekink                          # two panes in the terminal; press ? for the keys
spacepeekink file.pkg                 # view one file
spacepeekink -p file.dmg | less       # print the report
spacepeekink -d secret.yaml           # decode Base64
spacepeekink types                    # choose what Finder previews
```

The [guide](docs/guide.md) has every key, the editor, and the limits.

## Safety

- Files are read, never run. Disk images are not mounted and packages are not installed.
- The app and its Finder previews are sandboxed and have no network access. They see only folders you allow.
- The terminal command is not sandboxed. It uses the network only for `spacepeekink update`.
- The findings describe what a file can do. They are not a malware verdict.

## Source

Each [release](https://github.com/Vovvka/spacepeekink/releases) has the source of that version as `SpacePeekInk-<version>-source.zip`, with
build instructions in its README. What changed: [CHANGELOG](CHANGELOG.md).

## License

[MIT](LICENSE)
