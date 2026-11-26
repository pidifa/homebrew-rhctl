class Rhctl < Formula
  desc "High-performance Rust CLI tool for remote host management"
  homepage "https://github.com/pidifa/rhctl"
  version "1.0.10"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/pidifa/rhctl/releases/download/v1.0.10/rhctl-v1.0.10-macos-arm64"
      sha256 "c02a4d3ca646b6bacb6b4a88725b6ed54c9ead3f7cfabe03e0bc827a01233bc0"
    end
    on_intel do
      url "https://github.com/pidifa/rhctl/releases/download/v1.0.10/rhctl-v1.0.10-macos-x86_64"
      sha256 "c2780d45f958cd24614bd0126df32b20079016ee9a00e1db56821fc3aafc0d7c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pidifa/rhctl/releases/download/v1.0.10/rhctl-v1.0.10-linux-x86_64"
      sha256 "e6b9d4bdb0a624522701b087c89d9dd8cf7e15831259bdecb3140e48688f5574"
    end
  end

  def install
    bin.install Dir["rhctl*"].first => "rhctl"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/rhctl --help")
  end
end
