class Waitfor < Formula
  desc "Zero-dependency condition waiter and notifier for ports, HTTP, files, PIDs, and commands"
  homepage "https://github.com/msjurset/waitfor"
  url "https://github.com/msjurset/waitfor/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "ca6cc9cb9738c40798945e6f62bc54cd20e88227c6336e142b5e9e19aa50f620"
  license "MIT"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags:), "."
    man1.install "waitfor.1"
    zsh_completion.install "completions/_waitfor"
    bash_completion.install "completions/waitfor.bash" => "waitfor"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/waitfor -version")
  end
end
