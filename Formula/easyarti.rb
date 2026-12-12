class Easyarti < Formula
  desc "Start a local Tor proxy with Arti and verify the connection"
  homepage "https://github.com/Gitguy268/easyarti"
  url "https://github.com/Gitguy268/easyarti/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "338cb40c9a46626f0dcfb606b199b82765b222a9c9a9dac30bfe7d92db542bb3"
  license "MIT"
  head "https://github.com/Gitguy268/easyarti.git", branch: "main"

  depends_on "go" => :build
  depends_on "arti"

  def install
    system "go", "build", *std_go_args
  end

  def caveats
    <<~EOS
      Run easyarti doctor to check your setup. Run easyarti to connect to Tor.
      Only apps configured for socks5h://127.0.0.1:9150 use this proxy.
      Easyarti uses a separate profile without your existing bridge settings.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/easyarti --version")
    assert_equal "socks5h://127.0.0.1:9150", shell_output("#{bin}/easyarti url").strip
    assert_match "Arti ", shell_output("#{bin}/easyarti doctor --port #{free_port}")
  end
end
