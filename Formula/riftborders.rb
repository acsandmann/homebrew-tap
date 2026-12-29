class Riftborders < Formula
  desc "Window borders for macOS"
  homepage "https://github.com/acsandmann/riftborders"
  url "https://github.com/acsandmann/riftborders/releases/download/v0.5.1/riftborders-universal-macos-0.5.1.tar.gz"
  version "0.5.1"
  sha256 "5bba16cf0515494e864ab14e14df6fd12c0c0a8c2ad5cdcf1115c2bc9c02784c"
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
