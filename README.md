# Homebrew tap for Nyxel DICOM Viewer

[Nyxel](https://github.com/farivarlab/DICOM_Viewer) is an offline DICOM and NIfTI viewer with linked MPR, overlays and native 3D volume rendering. **Not For Diagnostic Use.**

Nyxel was called Lumen until 0.4.3. If you installed the `lumen` cask, `brew update && brew upgrade --cask` moves you to `nyxel`; Nyxel keeps your preferences and saved annotations.

```bash
brew install --cask farivarlab/nyxel/nyxel
```

- Update: `brew upgrade --cask nyxel`
- Remove: `brew uninstall --cask nyxel` (add `--zap` to also delete preferences and saved annotations in `~/Library/Application Support/Nyxel DICOM`)

Requires macOS 12 or later on Apple Silicon or Intel. The app is not signed with an Apple Developer ID or notarized: the first time you open it, macOS may say it cannot verify the developer. Open **System Settings → Privacy & Security** and choose **Open Anyway** for Nyxel.

## Maintainers

The cask is generated from a published release's checksum files, from a checkout of the main repository:

```bash
python build_tools/homebrew_cask.py X.Y.Z > <this tap>/Casks/nyxel.rb
```

See the release steps in the main repository's `CLAUDE.md`.
