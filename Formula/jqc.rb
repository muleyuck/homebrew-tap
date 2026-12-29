class Jqc < Formula
  desc "Query and edit JSON with comments (JSONC) using jq"
  homepage "https://github.com/muleyuck/jqc"
  version "0.4.3"
  license "MIT"

  depends_on "jq"

  on_macos do
    on_arm do
      url "https://github.com/muleyuck/jqc/releases/download/v#{version}/jqc-aarch64-apple-darwin.tar.xz"
      sha256 "5f8d8e96d36f10908d1e2839449e1ef23d88e55887627e538ad62c253db14dd9"
    end
    on_intel do
      url "https://github.com/muleyuck/jqc/releases/download/v#{version}/jqc-x86_64-apple-darwin.tar.xz"
      sha256 "994a4729cda44eb975655367b2483afbedfe40cf4a228db4dc6259ed773ff603"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/muleyuck/jqc/releases/download/v#{version}/jqc-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "521702404ab0daceca99d3e0d02aab02d4b67b474e7dcc63accecddd2df7da6a"
    end
    on_intel do
      url "https://github.com/muleyuck/jqc/releases/download/v#{version}/jqc-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c780cd9145d8911722e00e266c0932d1dc7a0f6d799263512ae2e1b777536d61"
    end
  end

  def install
    bin.install "jqc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jqc --version")
  end
end
