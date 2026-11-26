# Homebrew tap for Lumen DICOM Viewer

[Lumen](https://github.com/farivarlab/DICOM_Viewer) is an offline DICOM and NIfTI viewer with linked MPR, overlays and native 3D volume rendering. **Not For Diagnostic Use.**

```bash
brew install --cask farivarlab/lumen/lumen
```

- Update: `brew upgrade --cask lumen`
- Remove: `brew uninstall --cask lumen` (add `--zap` to also delete preferences and saved annotations in `~/Library/Application Support/Lumen DICOM`)

Requires macOS 12 or later on Apple Silicon or Intel. The app is not signed with an Apple Developer ID or notarized: the first time you open it, macOS may say it cannot verify the developer. Open **System Settings → Privacy & Security** and choose **Open Anyway** for Lumen.

## Maintainers

The cask is generated from a published release's checksum files, from a checkout of the main repository:

```bash
python build_tools/homebrew_cask.py X.Y.Z > <this tap>/Casks/lumen.rb
```

See the release steps in the main repository's `CLAUDE.md`.
