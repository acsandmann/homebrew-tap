class Riftborders < Formula
  desc "Window borders for macOS"
  homepage "https://github.com/acsandmann/riftborders"
  url "https://github.com/acsandmann/riftborders/releases/download/v0.5.0/riftborders-universal-macos-0.5.0.tar.gz"
  version "0.5.0"
  sha256 "0ee069c82c61e2b52be3ce79ffdc4ef0ac141ed0086caa8200854b29bcf81bff"
  license "AGPL-3.0-only"
  depends_on macos: :sequoia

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
