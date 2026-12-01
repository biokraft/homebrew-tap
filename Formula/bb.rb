class Bb < Formula
  desc "Bitbucket Cloud CLI"
  homepage "https://github.com/biokraft/bbcloud"
  license "MIT"
  version "0.26.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/biokraft/bbcloud/releases/download/v0.26.2/bbcloud-v0.26.2-aarch64-apple-darwin.tar.gz"
      sha256 "265a9cbe0a756e6150b621debda6426e847102ac997d3ebd4a7c8d8abe62c919"
    else
      url "https://github.com/biokraft/bbcloud/releases/download/v0.26.2/bbcloud-v0.26.2-x86_64-apple-darwin.tar.gz"
      sha256 "8893e718d08c7ab5ad15058f938eb15673ebb5e95f69afa137bfa11e88461614"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/biokraft/bbcloud/releases/download/v0.26.2/bbcloud-v0.26.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bf000a87d036068dd214e92443a520c2532bd80f72ca1fb7002284a1e59a36fe"
    else
      url "https://github.com/biokraft/bbcloud/releases/download/v0.26.2/bbcloud-v0.26.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0b32f69540e70661e8369e9a85136c454122b087493b2ca59f5bfefa2f813342"
    end
  end

  def install
    bin.install "bb"
  end

  test do
    system "#{bin}/bb", "--version"
  end
end
