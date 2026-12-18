# Kimchictl formula rendered by .github/workflows/release.yml — edit the
# template here, never the generated file in getkimchi/homebrew-tap.
class Kimchictl < Formula
  desc "CLI for kimchi remote workspaces"
  homepage "https://github.com/getkimchi/kimchictl"
  version "0.0.32"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/getkimchi/kimchictl/releases/download/0.0.32/kimchictl-darwin-arm64"
      sha256 "1694c61464694390cb2c731cef53618ee0e2d1576fd797e6d59753f182f23bc1"
    else
      url "https://github.com/getkimchi/kimchictl/releases/download/0.0.32/kimchictl-darwin-x64"
      sha256 "19e0462d8e5fa908a626cbf749b56335b08af64d56ffccf8115cfd43c660205e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/getkimchi/kimchictl/releases/download/0.0.32/kimchictl-linux-arm64"
      sha256 "e4244d7d22230da5ca6eaa80fe2a84874e3dd313432c5a807a114566f447d723"
    else
      url "https://github.com/getkimchi/kimchictl/releases/download/0.0.32/kimchictl-linux-x64"
      sha256 "ecb9e87c97722869f2d0746beb7ab45b1ac72af39287331dcd194ca6f7a51e82"
    end
  end

  def install
    bin.install Dir["kimchictl-*"].first => "kimchictl"
  end

  def post_install
    # Native SSH integration is configured at install time. Opt out with
    # KIMCHICTL_NO_SSH_SETUP=1; undo with `kimchictl ssh setup --uninstall`.
    unless ENV["KIMCHICTL_NO_SSH_SETUP"]
      system bin/"kimchictl", "ssh", "setup"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kimchictl version")
  end
end
