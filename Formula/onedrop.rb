class Onedrop < Formula
  desc "A full-stack address for every git worktree, on this computer or on OneDrop"
  homepage "https://onedrop.io"
  version "1.0.73"

  base = "https://github.com/onedrop-io/onedrop/releases/download/desktop-v#{version}"

  on_macos do
    on_arm do
      url "#{base}/onedrop-aarch64-apple-darwin.tar.gz"
      sha256 "ce3f0168eb3d5fdb9379a68ae79100c86a363a05e1dd943be3f678cfdbf7fcb5"
    end
    on_intel do
      url "#{base}/onedrop-x86_64-apple-darwin.tar.gz"
      sha256 "319f9e500a07727c1bb76152769aeeab4c94b6e023d82167876859f5ad735ffe"
    end
  end

  on_linux do
    on_intel do
      url "#{base}/onedrop-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d1bd2e394c047345dffce5a7efd58af6db9bcc6a69782fc3a7308e626460b9aa"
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
