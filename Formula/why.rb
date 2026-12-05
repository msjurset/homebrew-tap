class Why < Formula
  desc "Local-context command failure and error diagnostician"
  homepage "https://github.com/msjurset/why"
  url "https://github.com/msjurset/why/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "7830d1a9d86cee2abbdde96093f5021948c7065f4853d7481aa6b71f73eb51b8"
  license "MIT"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags:), "."
    man1.install "why.1"
    zsh_completion.install "completions/_why"
    bash_completion.install "completions/why.bash" => "why"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/why -version")
  end
end
