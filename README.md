# Homebrew tap for RadialConvert

This is the official [Homebrew](https://brew.sh) tap for [RadialConvert](https://github.com/ReVax-2007/RadialConvert), a macOS 26 menu bar app. You hold Control + Command and click a file in Finder, and a radial wheel of local conversions opens under the pointer: images, PDFs, OCR, audio, video and archives. The cask installs the universal (Apple silicon and Intel) DMG from the [RadialConvert releases page](https://github.com/ReVax-2007/RadialConvert/releases), checked against a SHA-256 checksum pinned in the cask.

## Install

```bash
brew tap ReVax-2007/radialconvert
```

```bash
brew install --cask radialconvert
```

Homebrew 7 asks you to trust the tap once, the first time you tap it:

```bash
brew trust revax-2007/radialconvert
```

Optional tools add more formats (MP3, WebM, GIF, StuffIt, split archives, TAR.ZST and more):

```bash
brew install ffmpeg unar zstd lz4 lzip xz
```

## First launch

1. Release builds are not notarized yet. Homebrew quarantines cask downloads, so the first launch shows a Gatekeeper dialog. **Right-click the app, choose Open, then Open again.** After that it opens normally.
2. RadialConvert has no Dock icon. Click its icon in the menu bar, then **Enable Shortcut…**, and turn RadialConvert on in **System Settings › Privacy & Security › Accessibility**.
3. The first time you use it on a Finder selection, allow it to control Finder.

To skip the Gatekeeper prompt, you can remove the quarantine attribute after installing. Only do this for software you trust, because it turns off a real protection:

```bash
sudo xattr -rd com.apple.quarantine /Applications/RadialConvert.app
```

The old `brew install --cask --no-quarantine` flag no longer works.

## Upgrade

```bash
brew upgrade --cask radialconvert
```

If the tap seems stale, run `brew update` first. Release builds are ad-hoc signed, so macOS may drop the Accessibility grant after an upgrade. Turn RadialConvert off and on again in **System Settings › Privacy & Security › Accessibility**.

## Uninstall

```bash
brew uninstall --cask radialconvert
```

This quits RadialConvert, removes its login item and deletes the app. To also delete its preferences (`~/Library/Preferences/com.radialconvert.app.plist`):

```bash
brew uninstall --zap --cask radialconvert
```

To reset the privacy permissions too:

```bash
tccutil reset Accessibility com.radialconvert.app
```

```bash
tccutil reset AppleEvents com.radialconvert.app
```

## Troubleshooting

| Symptom | Fix |
| --- | --- |
| "Refusing to load cask ... from untrusted tap" | `brew trust revax-2007/radialconvert` |
| "This software needs to be installed on macOS 26 or newer" | RadialConvert requires macOS 26 (Tahoe) |
| "It seems there is already an App at '/Applications/RadialConvert.app'" | Quit RadialConvert, then `brew install --cask --force radialconvert` |
| Gatekeeper dialog on first launch | Right-click the app and choose Open, or remove quarantine as shown above |
| The ⌃⌘-click stopped working after an upgrade | Turn RadialConvert off and on in Accessibility settings |

More help is in the [RadialConvert README](https://github.com/ReVax-2007/RadialConvert#troubleshooting).

## Maintaining this tap

The cask tracks one RadialConvert version at a time. After each release is published:

1. Put the new `version`, and the checksum from the release's `RadialConvert-<version>.dmg.sha256`, into `Casks/radialconvert.rb`.
2. Verify the cask:

   ```bash
   brew audit --cask --online radialconvert
   ```

3. Smoke-test into a scratch folder, which leaves `/Applications` untouched, then delete the folder:

   ```bash
   brew install --cask --appdir=/tmp/rc-brew-test radialconvert
   ```

`brew livecheck radialconvert` reports when the cask is behind the latest release.

## License

RadialConvert is source-available, not open-source. See [LICENSE](LICENSE) in this repository. It is the same license as the main RadialConvert repository.
