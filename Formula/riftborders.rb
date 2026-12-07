class Riftborders < Formula
  desc "Window borders for macOS"
  homepage "https://github.com/acsandmann/riftborders"
  url "https://github.com/acsandmann/riftborders/releases/download/v0.4.0/riftborders-universal-macos-0.4.0.tar.gz"
  version "0.4.0"
  sha256 "e1ccaf1d6ef8a81b6f9ba4be1e4ba8a2037fe84331e0b1aacbc0ae478466203f"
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
