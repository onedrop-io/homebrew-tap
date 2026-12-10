class Onedrop < Formula
  desc "A full-stack address for every git worktree, on this computer or on OneDrop"
  homepage "https://onedrop.io"
  version "1.0.77"

  base = "https://github.com/onedrop-io/onedrop/releases/download/desktop-v#{version}"

  on_macos do
    on_arm do
      url "#{base}/onedrop-aarch64-apple-darwin.tar.gz"
      sha256 "aa45743c1e13e597a5e04f89e63ce9c86b87cfdb931bde8e06a7270d1b2fd2cf"
    end
    on_intel do
      url "#{base}/onedrop-x86_64-apple-darwin.tar.gz"
      sha256 "f4bfda3a5698b308011413bebe4d8170e4edcd8aa4a5a7203cc60d9555da01c3"
    end
  end

  on_linux do
    on_intel do
      url "#{base}/onedrop-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0fbc546e9b7bd8e9bca60ba470c1d9116323c49d677e3a1d738a95dace6542c2"
    end
  end

  def install
    bin.install "onedrop"
  end

  service do
    run [opt_bin/"onedrop", "daemon"]
    keep_alive true
    log_path var/"log/onedrop.log"
    error_log_path var/"log/onedrop.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/onedrop --version")
  end
end
