class Hiddengems < Formula
  desc "Search your own files by meaning and ask questions about them, offline"
  homepage "https://github.com/elixirfuse/hiddengems"
  version "0.1.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    # For the ONNX Runtime that comes with it.
    depends_on macos: :sonoma
    on_arm do
      url "https://github.com/elixirfuse/hiddengems/releases/download/v0.1.1/hgem-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "073356cfe011d2ff57223a6b789774b1f1ecfc3c86950d3cdb7c9ebdd6315618"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/elixirfuse/hiddengems/releases/download/v0.1.1/hgem-0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2105e53ae21b0c00108ed843fbce5e9170029c935a584afb7ae1a6ac036073d4"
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
