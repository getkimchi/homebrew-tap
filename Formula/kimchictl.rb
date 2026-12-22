# Kimchictl formula rendered by .github/workflows/release.yml — edit the
# template here, never the generated file in getkimchi/homebrew-tap.
class Kimchictl < Formula
  desc "CLI for kimchi remote workspaces"
  homepage "https://github.com/getkimchi/kimchictl"
  version "0.0.33"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/getkimchi/kimchictl/releases/download/0.0.33/kimchictl-darwin-arm64"
      sha256 "4e7ba84f3f6f9d8ff167404922fd58399c556c69d626f052e863c7cae44444eb"
    else
      url "https://github.com/getkimchi/kimchictl/releases/download/0.0.33/kimchictl-darwin-x64"
      sha256 "cc6f133e317acf3f5d16420394bdf59b851ae8d00b8a34a7c1b1969bb9524d09"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/getkimchi/kimchictl/releases/download/0.0.33/kimchictl-linux-arm64"
      sha256 "5c31fb8b4cdd5901121ebe8336c0a1a9f696fc1c8e74f0ffe8374fce9573ef66"
    else
      url "https://github.com/getkimchi/kimchictl/releases/download/0.0.33/kimchictl-linux-x64"
      sha256 "06d93be1ccd33b6bb40351eee4da0d08cdc011609db59953386f710e80affc8a"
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
