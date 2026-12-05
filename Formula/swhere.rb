class Swhere < Formula
  desc "Zero-dependency local asset, port, command, alias, env, service, and config origin locator"
  homepage "https://github.com/msjurset/swhere"
  url "https://github.com/msjurset/swhere/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "01c57adc042b8a105aa622f6502591fd9c6e7c7f62a5db1d366532d1ce0b640b"
  license "MIT"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags:), "."
    man1.install "swhere.1"
    zsh_completion.install "completions/_swhere"
    bash_completion.install "completions/swhere.bash" => "swhere"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/swhere -version")
  end
end
