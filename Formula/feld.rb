class Feld < Formula
  desc "Agent Loop Control Plane"
  homepage "https://github.com/crestai-labs/feld"
  license "Apache-2.0"

  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/crestai-labs/feld/releases/download/v0.3.1/feld-v0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "93df3003f9c7f30ca03ac4e498889fcd21889b68f29df2b28c8c574ea601d2b1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/crestai-labs/feld/releases/download/v0.3.1/feld-v0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4f569f5d5c64f6e226cf27c985da7744865605c27057311ce4a8d75bbcab3972"
    end
  end

  def install
    # `feld` looks for the `feld-plugin-*` executables beside its own, so all of them go to bin.
    bin.install "feld"
    bin.install Dir["feld-plugin-*"]
    prefix.install "LICENSE", "NOTICE", "THIRD-PARTY-LICENSES.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/feld --version")
  end
end
