# Kimchictl formula rendered by .github/workflows/release.yml — edit the
# template here, never the generated file in getkimchi/homebrew-tap.
class Kimchictl < Formula
  desc "CLI for kimchi remote workspaces"
  homepage "https://github.com/getkimchi/kimchictl"
  version "0.0.29"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/getkimchi/kimchictl/releases/download/0.0.29/kimchictl-darwin-arm64"
      sha256 "ea6e3d7feaeeda092ca4601e7648a888dd083e77c7a84742e5a1d2c5b4178f3b"
    else
      url "https://github.com/getkimchi/kimchictl/releases/download/0.0.29/kimchictl-darwin-x64"
      sha256 "f5128ba506d68f5085fa0d496b1eb0a80603d7046e7b92e86fc1a5abed375129"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/getkimchi/kimchictl/releases/download/0.0.29/kimchictl-linux-arm64"
      sha256 "e28d882d0fa11fd9ecf39e9741c49743c641bf2ab03c6b2b99f7bb1a382ab98e"
    else
      url "https://github.com/getkimchi/kimchictl/releases/download/0.0.29/kimchictl-linux-x64"
      sha256 "08dc5fae4af5516abee31314a0f3e2d73494c591fc6109477506616fc9d87ca6"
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
