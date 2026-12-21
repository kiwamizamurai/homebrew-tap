class Uvcctl < Formula
  desc "Control UVC cameras on macOS, with live detection and an MCP server"
  homepage "https://github.com/kiwamizamurai/uvcctl"
  url "https://github.com/kiwamizamurai/uvcctl/releases/download/v0.2.0/uvcctl-0.2.0-macos-universal.tar.gz"
  sha256 "63f9a0e284e974849b4f165f967de14e41a618f654b6874c9c9a74a522f00840"
  license "MIT"

  depends_on macos: :sonoma

  def install
    bin.install "uvcctl"
    generate_completions_from_executable(bin/"uvcctl", "--generate-completion-script")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/uvcctl --version")
    assert_match "names", shell_output("#{bin}/uvcctl --help")
  end
end
