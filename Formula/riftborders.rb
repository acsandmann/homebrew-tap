class Riftborders < Formula
  desc "Window borders for macOS"
  homepage "https://github.com/acsandmann/riftborders"
  url "https://github.com/acsandmann/riftborders/releases/download/v0.1.0/riftborders-universal-macos-0.1.0.tar.gz"
  version "0.1.0"
  sha256 "c3de3fc6d7c640d4930732d8059d52e2ba44dec833c916ce03cf8a537f6a078c"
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
