class Omni < Formula
  desc "Local runner for GGUF and ONNX models: chat, vision, speech, images and more"
  homepage "https://github.com/Gitguy268/omni.cpp"
  url "https://github.com/Gitguy268/omni.cpp/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "65fed023a652055d9cbb40a8e4bfdda6f321429dd23c8490937f949320a48a37"
  license "MIT"
  head "https://github.com/Gitguy268/omni.cpp.git", branch: "main"

  depends_on "cmake" => :build
  depends_on "ninja" => :build

  # The engines, at the commits scripts/deps.sh pins.
  resource "llama.cpp" do
    url "https://github.com/ggml-org/llama.cpp/archive/918fe468dbaae80bcdaf975c1b368023f2578ead.tar.gz"
    sha256 "ab31786354b3a0f4cabbdef97baecd3c6885a44747ad2461fbd7495dda3d6abb"
  end

  resource "stable-diffusion.cpp" do
    url "https://github.com/leejet/stable-diffusion.cpp/archive/3d0df004429e5fe2f3bd0005873721ece7c0a3ea.tar.gz"
    sha256 "d05f13f46ea10864cb9bce100342e58ab1621dacab5e5ad613926bf6a69a51b0"
  end

  resource "whisper.cpp" do
    url "https://github.com/ggml-org/whisper.cpp/archive/79b11911d9d38c4be2fc7dc8b4efeff3324c090f.tar.gz"
    sha256 "083d9a199b1c430580b588c328005a76afc99286111d07d14c2152096d159b20"
  end

  def install
    %w[llama.cpp stable-diffusion.cpp whisper.cpp].each do |name|
      (buildpath/"third_party"/name).install resource(name)
    end
    system "cmake", "-S", ".", "-B", "build", "-G", "Ninja", "-DOMNI_TESTS=OFF", "-DGGML_NATIVE=OFF", *std_cmake_args
    system "cmake", "--build", "build", "--target", "omni-cli"
    bin.install "build/omni"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/omni --version")
    # A GGUF header with one key: omni should recognise it without loading anything.
    key = "general.architecture"
    gguf = ["GGUF", 3, 0, 1, key.bytesize].pack("a4L<Q<Q<Q<") + key + [8, 5].pack("L<Q<") + "llama"
    (testpath/"tiny.gguf").binwrite(gguf + ("\0" * 32))
    assert_match "\"engine\": \"llama\"", shell_output("#{bin}/omni info #{testpath}/tiny.gguf")
  end
end
