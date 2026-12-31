cask "tinydroid" do
  arch arm: "arm64", intel: "x86_64"

  version "0.11.5,1"
  sha256 arm:   "fa537ce19982fd02d78f4229a6b9de12c47d762787382ff8080635b4181058f9",
         intel: "cbb0879a8d7850191515d97a49ddd08967fc9c6ebc87ca1540d1c75e303d7fe5"

  url "https://github.com/Gitguy268/tinydroid/releases/download/mac-v#{version.csv.first}-#{version.csv.second}/Tinydroid-#{version.csv.first}-#{arch}.dmg"
  name "Tinydroid"
  desc "Runs Android apps without a virtual machine"
  homepage "https://github.com/Gitguy268/tinydroid"

  depends_on macos: :monterey

  app "Tinydroid.app"

  # The release build is not notarised; clear the download quarantine so it opens.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Tinydroid.app"]
  end

  uninstall quit: "io.github.gitguy268.tinydroid"

  zap trash: [
    "~/Library/Application Support/Tinydroid",
    "~/Library/Preferences/io.github.gitguy268.tinydroid.plist",
  ]

  caveats <<~EOS
    Tinydroid is free for noncommercial use only (PolyForm Noncommercial 1.0.0).
    It is not signed by Apple. The cask removes the quarantine flag after install.
    `brew uninstall --zap` also deletes the Android apps and their data.
  EOS
end
