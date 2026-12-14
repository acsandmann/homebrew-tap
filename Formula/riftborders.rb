class Riftborders < Formula
  desc "Window borders for macOS"
  homepage "https://github.com/acsandmann/riftborders"
  url "https://github.com/acsandmann/riftborders/releases/download/v0.4.5/riftborders-universal-macos-0.4.5.tar.gz"
  version "0.4.5"
  sha256 "0f2e5dff08ff1e17a94a709d703cb684a29e52e355c9235657ba6536cca883b7"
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
