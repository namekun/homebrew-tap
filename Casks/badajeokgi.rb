cask "badajeokgi" do
  version "0.1.1"
  sha256 "d4a8461c141f8c18bb4a329cce2d0ad81eaffd692d13fbaccd4f0bc50c8d6c30"

  url "https://github.com/namekun/badajeokgi-releases/releases/download/v#{version}/Badajeokgi-#{version}.dmg"
  name "받아적기"
  name "Badajeokgi"
  desc "Local transcription with speaker separation for system audio and files"
  homepage "https://github.com/namekun/badajeokgi-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "받아적기.app"

  uninstall quit: "dev.local.badajeokgi"

  zap trash: [
    "~/Library/Application Support/dev.local.badajeokgi",
    "~/Library/Caches/dev.local.badajeokgi",
    "~/Library/Preferences/dev.local.badajeokgi.plist",
    "~/Library/Saved Application State/dev.local.badajeokgi.savedState",
    "~/Library/WebKit/dev.local.badajeokgi",
  ]

  caveats <<~EOS
    Download a transcription model (about 2.3 GB) in Settings (⌘,) on first launch.
    Recording needs System Settings > Privacy & Security >
    Screen & System Audio Recording to be enabled for 받아적기.
  EOS
end
