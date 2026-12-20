class Mnrh < Formula
  desc "Personal macOS utilities for development machines"
  homepage "https://github.com/kopylovis/mnrh-utils"
  url "https://github.com/kopylovis/mnrh-utils.git",
      tag:      "v2.1.0",
      revision: "1094fb9734073a5bf0788e4c3ce08af719b2e407"
  head "https://github.com/kopylovis/mnrh-utils.git", branch: "master"

  depends_on :macos

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/mnrh"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/mnrh --version").strip
    disk_help = shell_output("#{bin}/mnrh disk --help")
    assert_match "mnrh disk audit", disk_help
    assert_match "mnrh disk snapshots", disk_help
    assert_match "mnrh ram audit", shell_output("#{bin}/mnrh ram --help")
  end
end
