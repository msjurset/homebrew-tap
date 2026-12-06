class Swhere < Formula
  desc "Zero-dependency local asset, port, command, alias, env, service, and config origin locator"
  homepage "https://github.com/msjurset/swhere"
  url "https://github.com/msjurset/swhere/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "1d21d5a298286e787aa35aad0ebc01de5a23b6420a34d4e1e1119a72fd61e444"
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
