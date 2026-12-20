class Mnrh < Formula
  desc "Personal macOS utilities for development machines"
  homepage "https://github.com/kopylovis/mnrh-utils"
  url "https://github.com/kopylovis/mnrh-utils.git",
      tag:      "v2.0.0",
      revision: "f83070042b6bf2a12ad24f679eb82bd24f4ffbfe"
  head "https://github.com/kopylovis/mnrh-utils.git", branch: "master"

  depends_on :macos

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/mnrh"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/mnrh --version").strip
    assert_match "mnrh disk audit", shell_output("#{bin}/mnrh disk --help")
    assert_match "mnrh ram audit", shell_output("#{bin}/mnrh ram --help")
  end
end
