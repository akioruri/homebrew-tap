cask "kagami" do
  version "0.1.0"
  sha256 "27abb9692b5fdc978f3e8cd7940cf1df3ff08a630971d0dbc82a821a60bccfda"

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
