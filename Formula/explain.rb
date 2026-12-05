class Explain < Formula
  desc "Local-context-aware shell command and pipeline deconstructor with risk assessment"
  homepage "https://github.com/msjurset/explain"
  url "https://github.com/msjurset/explain/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "eae15085dd5d24523e06fa6f54ea0e4b4a6b24088be4cc5cdbbe9b5a22422e36"
  license "MIT"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags:), "."
    man1.install "explain.1"
    zsh_completion.install "completions/_explain"
    bash_completion.install "completions/explain.bash" => "explain"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/explain -version")
  end
end
