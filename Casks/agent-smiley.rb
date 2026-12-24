cask "agent-smiley" do
  version "0.2.0"
  sha256 "da6f0660c446e4baa81b85159539a15d5d26eb3f09013f40d8b1cb831555fb4c"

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
