class Docbrain < Formula
  desc "AI-powered documentation intelligence CLI"
  homepage "https://github.com/docbrain-ai/docbrain"
  version "1.6.8"
  license "BSL-1.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/docbrain-ai/docbrain/releases/download/v1.6.8/docbrain-darwin-arm64"
      sha256 "8de4d90c625b1134e18e19d724b4cd10530d0a6db1888f61a67d8c1f82a6694f"
    else
      url "https://github.com/docbrain-ai/docbrain/releases/download/v1.6.8/docbrain-darwin-amd64"
      sha256 "20388c395b0633c8aaee0021c3f4e58772ac208ca8178078e85a249896d1a992"
    end
  end

  on_linux do
    # This job publishes no linux-arm64 binary. docbrain-cli reaches TLS
    # through reqwest's default native-tls, which is OpenSSL on Linux, and
    # cross-compiling that to aarch64 needs an arm64 sysroot the hosted
    # runners do not have.
    #
    # Stating that as depends_on rather than leaving on_linux
    # unconditional: previously an arm64 Linux host was handed the x86_64
    # binary, installed it happily, and then failed at exec with a message
    # that says nothing about architecture. brew's own unsupported-arch
    # error is the honest answer until the binary exists.
    depends_on arch: :x86_64
    url "https://github.com/docbrain-ai/docbrain/releases/download/v1.6.8/docbrain-linux-amd64"
    sha256 "cd973e5cd9c62116e971f89d83dc14322276682b5ede9c93de01361fecacec6a"
  end

  def install
    binary = stable.url.split("/").last
    bin.install binary => "docbrain"
  end

  test do
    assert_match "docbrain", shell_output("\#{bin}/docbrain --help")
  end
end
