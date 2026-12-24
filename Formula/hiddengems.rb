class Hiddengems < Formula
  desc "Search your own files by meaning and ask questions about them, offline"
  homepage "https://github.com/elixirfuse/hiddengems"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    # For the ONNX Runtime that comes with it.
    depends_on macos: :sonoma
    on_arm do
      url "https://github.com/elixirfuse/hiddengems/releases/download/v0.1.0/hgem-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "df1605d61f67e70038a6102c1fb764bfa7f0839edb4be14276f9b9330d6aed90"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/elixirfuse/hiddengems/releases/download/v0.1.0/hgem-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e4cc4893d250778ee6467ddf63f33a75fefa289ce8e4f04843b84c97359060bd"
    end
  end

  def install
    # `hgem` follows the link and finds its libraries beside itself.
    libexec.install Dir["*"]
    bin.install_symlink libexec/"hgem"
  end

  def caveats
    <<~EOS
      Download the models for search and answers (up to 4.4 GB):
        hgem setup
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hgem --version")
  end
end
