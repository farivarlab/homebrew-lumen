cask "lumen" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.2"
  sha256 arm:   "6631da708b6ed0179671ccb477813c9010326d1c97ca74dff761abfcaa3311e9",
         intel: "1835aa92f470683aca3e5682bc05d6cbe91713b8c95464131dc127955048c4fe"

  url "https://github.com/farivarlab/DICOM_Viewer/releases/download/v#{version}/Lumen-#{version}-macos-#{arch}.zip"
  name "Lumen DICOM Viewer"
  desc "Offline DICOM and NIfTI viewer with MPR and 3D volume rendering"
  homepage "https://github.com/farivarlab/DICOM_Viewer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "Lumen.app"

  zap trash: "~/Library/Application Support/Lumen DICOM"

  caveats <<~EOS
    Lumen is not signed with an Apple Developer ID or notarized. The first time you
    open it, macOS may say it cannot verify the developer: open System Settings >
    Privacy & Security and choose "Open Anyway" for Lumen.

    Not For Diagnostic Use. Research and education software.
  EOS
end
