class Onedrop < Formula
  desc "A full-stack address for every git worktree, on this computer or on OneDrop"
  homepage "https://onedrop.io"
  version "1.0.71"

  base = "https://github.com/onedrop-io/onedrop/releases/download/desktop-v#{version}"

  on_macos do
    on_arm do
      url "#{base}/onedrop-aarch64-apple-darwin.tar.gz"
      sha256 "88df5bd47182f74ef8dbb5212824fa24dcd11971672092e1c32915fcae3507da"
    end
    on_intel do
      url "#{base}/onedrop-x86_64-apple-darwin.tar.gz"
      sha256 "28e145c45da5b8b292ac516846f1b0ca6a5cb1b18f139148e2854d5ccceb590e"
    end
  end

  on_linux do
    on_intel do
      url "#{base}/onedrop-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9d6ea65cc8751ee759c07343125ed61783eb80d5b575b396f07e865c7ce9c21d"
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
