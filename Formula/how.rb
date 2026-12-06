class How < Formula
  desc "Local-context command assistant and explainer using only installed tools"
  homepage "https://github.com/msjurset/how"
  url "https://github.com/msjurset/how/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "f891ca1bb0d0d7fda0b50318a4294379a07a47ddee767972cc42d53b89600945"
  license "MIT"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags:), "."
    man1.install "how.1"
    zsh_completion.install "completions/_how"
    bash_completion.install "completions/how.bash" => "how"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/how -version")
  end
end
