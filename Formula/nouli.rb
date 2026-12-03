class Nouli < Formula
  desc "Multi-turn harness for decision models"
  homepage "https://nouli.ai/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
  end

  if OS.mac?
    url "https://github.com/nouli-ai/nouli/releases/download/v0.6.1/nouli-0.6.1-aarch64-apple-darwin.tar.gz"
    sha256 "05d4ed03fb74cf4cad7a3641b059b338ea881c29e97477be722b124f0cc6d64c"
  elsif Hardware::CPU.arm?
    url "https://github.com/nouli-ai/nouli/releases/download/v0.6.1/nouli-0.6.1-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "3d61fa5bbce7602b6569e4d51d8bf8133d5a2b511d08016476d464247d4c78e7"
  else
    url "https://github.com/nouli-ai/nouli/releases/download/v0.6.1/nouli-0.6.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "1317487b73a085ba29aa00a59681e479cc21dce0836f2d37c022b43b11e7daef"
  end

  def install
    if OS.linux? && OS::Linux::Glibc.system_version < Version.new("2.38")
      odie "Nouli requires system glibc 2.38 or newer; use Ubuntu 24.04 or a compatible GNU/Linux system"
    end
    bin.install "nouli"
  end

  test do
    assert_equal "nouli #{version}", shell_output("#{bin}/nouli --version").strip
    assert_match "Usage: nouli", shell_output("#{bin}/nouli --help")
    refute_path_exists testpath/".nouli"
  end
end
