cask "agent-smiley" do
  version "0.1.0"
  sha256 "b95086efaa6aa258ac634aeb594f6c1133a5770ab4952892726884a813adc667"

  url "https://github.com/Gitguy268/agent-smiley/releases/download/v#{version}/AgentSmiley-#{version}-macos-arm64.zip"
  name "Agent Smiley"
  desc "Floating smiley that shows whether your coding agents work, wait or are done"
  homepage "https://gitguy268.github.io/agent-smiley/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "AgentSmiley.app"

  # The release build is not notarised; clear the download quarantine so it opens.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/AgentSmiley.app"]
  end

  uninstall quit: "io.github.gitguy268.agentsmiley"

  zap trash: [
    "~/.agent-smiley",
    "~/Library/Preferences/io.github.gitguy268.agentsmiley.plist",
  ]

  caveats <<~EOS
    Agent Smiley is not signed by Apple. The cask removes the quarantine flag after install.
    Before you uninstall, turn off Watch in its menu for each agent to take its hooks out.
    Left behind, they do nothing.
  EOS
end
