class Onedrop < Formula
  desc "A full-stack address for every git worktree, on this computer or on OneDrop"
  homepage "https://onedrop.io"
  version "1.0.70"

  base = "https://github.com/onedrop-io/onedrop/releases/download/desktop-v#{version}"

  on_macos do
    on_arm do
      url "#{base}/onedrop-aarch64-apple-darwin.tar.gz"
      sha256 "80943ee6057b57c1e8a326e4a9e28bb28d88954c8802d20d99e950bd3dcb50a9"
    end
    on_intel do
      url "#{base}/onedrop-x86_64-apple-darwin.tar.gz"
      sha256 "9312ca2154e86107bec625168288aba135a5322c0900cba39b87103efde07439"
    end
  end

  on_linux do
    on_intel do
      url "#{base}/onedrop-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2342a4f7deb7740dad22e495aaa26d5646c9674aa567f162d2dd7c10a3ff0e05"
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
