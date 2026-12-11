# Kimchictl formula rendered by .github/workflows/release.yml — edit the
# template here, never the generated file in getkimchi/homebrew-tap.
class Kimchictl < Formula
  desc "CLI for kimchi remote workspaces"
  homepage "https://github.com/getkimchi/kimchictl"
  version "0.0.30"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/getkimchi/kimchictl/releases/download/0.0.30/kimchictl-darwin-arm64"
      sha256 "aba1c09f3031bd492865141ccde2e62e1c1f49d2208ae9b05f084c432ba5a02b"
    else
      url "https://github.com/getkimchi/kimchictl/releases/download/0.0.30/kimchictl-darwin-x64"
      sha256 "7a31d3c324bd24df636efbae1415641cc62b00f10df1b69a55d94cb250b5ba01"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/getkimchi/kimchictl/releases/download/0.0.30/kimchictl-linux-arm64"
      sha256 "4e2912a2abf428bbcd3ef37a8d0e488489988c4a096440c10e2b08efb1cad03b"
    else
      url "https://github.com/getkimchi/kimchictl/releases/download/0.0.30/kimchictl-linux-x64"
      sha256 "23d1c41ec4ded338f5fb525a2a24ba9824fb1904f7864834fcec274feaf60367"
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
