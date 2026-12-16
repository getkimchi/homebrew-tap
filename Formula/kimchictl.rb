# Kimchictl formula rendered by .github/workflows/release.yml — edit the
# template here, never the generated file in getkimchi/homebrew-tap.
class Kimchictl < Formula
  desc "CLI for kimchi remote workspaces"
  homepage "https://github.com/getkimchi/kimchictl"
  version "0.0.31"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/getkimchi/kimchictl/releases/download/0.0.31/kimchictl-darwin-arm64"
      sha256 "1d3de8610c000f095ce11c02aaf0202677d2abf9212e9180c30bba97d6fc7f41"
    else
      url "https://github.com/getkimchi/kimchictl/releases/download/0.0.31/kimchictl-darwin-x64"
      sha256 "d3bcf02ca218a08d18234a37dc205a2b0c60f5bd61920a931ce14408fbfbc830"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/getkimchi/kimchictl/releases/download/0.0.31/kimchictl-linux-arm64"
      sha256 "45e6bbc789b3e28721aedba0204996d8b22cdabaa21ace4ba5921a5db6fdec89"
    else
      url "https://github.com/getkimchi/kimchictl/releases/download/0.0.31/kimchictl-linux-x64"
      sha256 "3df3fcaaa1f9d90120d544a30016432a851994a212bfdb9fa150d035c2409222"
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
