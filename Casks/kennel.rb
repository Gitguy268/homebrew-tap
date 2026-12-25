cask "kennel" do
  version "0.1.0"
  sha256 "b86ced9af039885ca2ff57b2e169628dfbe798e4afde9cd3253ee0929094df53"

  url "https://github.com/Gitguy268/kennel/releases/download/v#{version}/Kennel_#{version}_aarch64.dmg"
  name "Kennel"
  desc "Virtual machines without the setup"
  homepage "https://github.com/Gitguy268/kennel"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Kennel.app"

  # The release build is not notarised; clear the download quarantine so it opens.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Kennel.app"]
  end

  uninstall quit: "io.github.gitguy268.kennel"

  zap trash: [
    "~/.kennel",
    "~/Library/Application Support/io.github.gitguy268.kennel",
    "~/Library/Caches/io.github.gitguy268.kennel",
    "~/Library/WebKit/io.github.gitguy268.kennel",
  ]

  caveats <<~EOS
    Kennel is not signed by Apple. The cask removes the quarantine flag after install.
    Your machines stay in the folder Kennel in your home folder, also after `brew uninstall --zap`.
  EOS
end
