cask "linkclean" do
  version "0.1.0"
  sha256 "61e555bd86412c8e360e192ef04ae531ae686edfab7df376d200a9ccc445afe9"

  url "https://github.com/Gitguy268/linkclean/releases/download/v#{version}/LinkClean-#{version}-macos-arm64.zip"
  name "LinkClean"
  desc "Menu bar app that strips tracking parameters from copied links"
  homepage "https://gitguy268.github.io/linkclean/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "LinkClean.app"

  # The release build is not notarised; clear the download quarantine so it opens.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/LinkClean.app"]
  end

  uninstall quit: "io.github.gitguy268.linkclean"

  zap trash: "~/Library/Preferences/io.github.gitguy268.linkclean.plist"

  caveats <<~EOS
    LinkClean is not signed by Apple. The cask removes the quarantine flag after install.
  EOS
end
