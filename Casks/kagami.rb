cask "kagami" do
  version "0.1.1"
  sha256 "a2db8c1e219997f999a41f6e63b7877f10d08e43dcb3764fbb816edb6ed0125c"

  url "https://github.com/akioruri/kagami/releases/download/v#{version}/Kagami-#{version}.dmg"
  name "Kagami"
  desc "Native remote desktop client for RustDesk"
  homepage "https://github.com/akioruri/kagami"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Kagami.app"

  zap trash: [
    "~/Library/Application Scripts/com.akioruri.kagami",
    "~/Library/Application Support/Kagami",
    "~/Library/Containers/com.akioruri.kagami",
    "~/Library/Preferences/com.akioruri.kagami.plist",
  ]
end
