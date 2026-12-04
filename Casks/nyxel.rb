cask "nyxel" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.0"
  sha256 arm:   "32382eb583aba57b4e98be266221ddecb7fa6975fe438c042ba835d663565d0d",
         intel: "d8ac64a763b291a46407f088108d0882fcf5f4105a20333db57ff1def0cb5cc2"

  url "https://github.com/farivarlab/DICOM_Viewer/releases/download/v#{version}/Nyxel-#{version}-macos-#{arch}.zip"
  name "Nyxel DICOM Viewer"
  desc "Offline DICOM and NIfTI viewer with MPR and 3D volume rendering"
  homepage "https://github.com/farivarlab/DICOM_Viewer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Nyxel.app"

  zap trash: "~/Library/Application Support/Nyxel DICOM"

  caveats <<~EOS
    Nyxel is not signed with an Apple Developer ID or notarized. The first time you
    open it, macOS may say it cannot verify the developer: open System Settings >
    Privacy & Security and choose "Open Anyway" for Nyxel.

    Not For Diagnostic Use. Research and education software.
  EOS
end
