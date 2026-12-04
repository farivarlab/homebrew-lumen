cask "lumen" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.3"
  sha256 arm:   "ee56df0df67ce053182dcaeff78b4758ef8db67a9a1f759eb57b8b1c1613b8b9",
         intel: "c843282b91c79f3b5e07c456c559ae1967b2d8d6399cf542cc7ce2f87e746803"

  url "https://github.com/farivarlab/DICOM_Viewer/releases/download/v#{version}/Lumen-#{version}-macos-#{arch}.zip"
  name "Lumen DICOM Viewer"
  desc "Offline DICOM and NIfTI viewer with MPR and 3D volume rendering"
  homepage "https://github.com/farivarlab/DICOM_Viewer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Lumen.app"

  zap trash: "~/Library/Application Support/Lumen DICOM"

  caveats <<~EOS
    Lumen is not signed with an Apple Developer ID or notarized. The first time you
    open it, macOS may say it cannot verify the developer: open System Settings >
    Privacy & Security and choose "Open Anyway" for Lumen.

    Not For Diagnostic Use. Research and education software.
  EOS
end
