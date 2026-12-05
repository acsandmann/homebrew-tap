class Riftborders < Formula
  desc "Window borders for macOS"
  homepage "https://github.com/acsandmann/riftborders"
  url "https://github.com/acsandmann/riftborders/releases/download/v0.3.0/riftborders-universal-macos-0.3.0.tar.gz"
  version "0.3.0"
  sha256 "2ffe325a11416e93859b44a683e1f6c2d406345e4023284ba6745e2b1b7143ac"
  license "AGPL-3.0-only"
  depends_on :macos

  def install
    bin.install "riftborders"
  end

  service do
    run [opt_bin/"riftborders"]
    run_at_load true
    process_type :interactive
    error_log_path var/"log/riftborders.log"
  end

  test do
    assert_equal "riftborders #{version}", shell_output("#{bin}/riftborders --version").strip
  end
end
