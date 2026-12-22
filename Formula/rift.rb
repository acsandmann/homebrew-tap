class Rift < Formula
  desc "Tiling window manager for macOS"
  homepage "https://github.com/acsandmann/rift"
  url "https://github.com/acsandmann/rift/releases/download/v0.9.4/rift-app-universal-macos-0.9.4.tar.gz"
  version "0.9.4"
  sha256 "ec9fd38f55ab03266e415c7d8cf6842e4d55239eb9887fbe24c07b57e0d36192"
  license "Apache-2.0"
  head "https://github.com/acsandmann/rift.git", branch: "main"

  def install
    prefix.install "Rift.app"
    bin.install_symlink prefix/"Rift.app/Contents/MacOS/rift"
    bin.install "rift-cli"
    pkgshare.install "rift.default.toml"
  end

  def caveats
      <<~EOS
        Rift requires Accessibility permissions to control windows.
        Grant permissions in System Settings > Privacy & Security > Accessibility.

        To copy the example configuration:
          mkdir -p ~/.config/rift && cp #{pkgshare}/rift.default.toml ~/.config/rift/config.toml
      EOS
  end

  service do
    run "#{opt_prefix}/Rift.app/Contents/MacOS/rift"
    environment_variables PATH: std_service_path_env, LANG: "en_US.UTF-8"
    keep_alive true
    process_type :interactive
    require "etc"
    user = (Etc.getpwuid(Process.uid).name rescue "unknown")
    log_path "/tmp/rift_#{user}.out.log"
    error_log_path "/tmp/rift_#{user}.err.log"
  end

  #test do
  #  system "#{bin}/rift", "--version"
  #end
end
