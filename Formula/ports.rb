class Ports < Formula
  desc "Interactive Bubble Tea TUI and CLI for inspecting and managing listening ports"
  homepage "https://github.com/msjurset/ports"
  url "https://github.com/msjurset/ports/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "4c80700aa31279293d6d11a8ed83c6dd039bae746c6ef41bb8138ae7d6d69908"
  license "MIT"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags:), "."
    man1.install "ports.1"
    zsh_completion.install "completions/_ports"
    bash_completion.install "completions/ports.bash" => "ports"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ports -version")
  end
end
